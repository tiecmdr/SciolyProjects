"""Execute thermo.tibasic's numeric/control-flow subset, not a TI OS emulator."""

import ast
import io
import math
from pathlib import Path
import re
import tokenize
import unittest

from prepare_import import make_paste_body


SOURCE = Path(__file__).resolve().parents[1] / "thermo.tibasic"
R = 8.31446261815324


class ImportFormatTests(unittest.TestCase):
    @staticmethod
    def split_statements(text):
        statements = []
        quoted = False
        start = 0
        for position, char in enumerate(text):
            if char == '"':
                quoted = not quoted
            elif char == ":" and not quoted and text[position:position + 2] != ":=":
                statements.append(text[start:position])
                start = position + 1
        statements.append(text[start:])
        return statements

    def test_paste_file_is_current_and_has_no_empty_statements_or_line_breaks(self):
        expected = make_paste_body(SOURCE.read_text(encoding="ascii"))
        actual = SOURCE.with_name("thermo_paste.txt").read_bytes().decode("ascii")
        self.assertEqual(actual, expected, "Run python -B prepare_import.py after source edits")
        self.assertNotIn("\r", actual)
        self.assertNotIn("\n", actual)
        statements = self.split_statements(actual)
        self.assertTrue(all(statements))
        original_body = [
            line.strip()
            for line in SOURCE.read_text(encoding="ascii").splitlines()[2:-1]
            if line.strip()
        ]
        self.assertEqual(statements, original_body)

    def test_separator_generation_preserves_strings_and_assignment(self):
        source = (
            'Define thermo()=\nPrgm\nLocal mass\n\n'
            'mass:=0.1\nDisp "Q: into system",mass\nEndPrgm\n'
        )
        self.assertEqual(
            make_paste_body(source),
            'Local mass:mass:=0.1:Disp "Q: into system",mass',
        )
        self.assertEqual(
            self.split_statements(make_paste_body(source)),
            ["Local mass", "mass:=0.1", 'Disp "Q: into system",mass'],
        )

    def test_import_rejects_native_eff_function_as_a_local_name(self):
        source = 'Define thermo()=\nPrgm\nLocal power,Eff\nDisp "Test"\nEndPrgm\n'
        with self.assertRaisesRegex(ValueError, "built-in eff"):
            make_paste_body(source)


class TiList:
    def __init__(self, size):
        self.values = [0] * int(size)

    def __getitem__(self, index):
        return self.values[index - 1]

    def __setitem__(self, index, value):
        self.values[index - 1] = value


class ProgramReturn(Exception):
    pass


class ProgramGoto(Exception):
    pass


class BasicProgram:
    """Only implements statements used by this source; reject anything else."""

    def __init__(self):
        lines = [line.strip() for line in SOURCE.read_text().splitlines()]
        self.assert_header(lines)
        self.locals = set(lines[2][6:].split(","))
        position = 3
        while lines[position].startswith("Local "):
            self.locals.update(lines[position][6:].split(","))
            position += 1
        self.lines = [line for line in lines[position:-1] if line]
        self.tree, end = self.parse(0)
        if end != len(self.lines):
            raise AssertionError("Unmatched control-flow terminator")
        self.labels = {
            node[1][4:]: index + 1
            for index, node in enumerate(self.tree)
            if node[0] == "statement" and node[1].startswith("Lbl ")
        }

    @staticmethod
    def assert_header(lines):
        if lines[:2] != ["Define thermo()=", "Prgm"] or lines[-1] != "EndPrgm":
            raise AssertionError("Invalid program wrapper")
        if not lines[2].startswith("Local "):
            raise AssertionError("Missing locals")

    def parse(self, position):
        nodes = []
        while position < len(self.lines):
            line = self.lines[position]
            if line in ("Else", "EndIf", "EndFor") or line.startswith("ElseIf "):
                break
            if line.startswith("If "):
                branches = []
                while line.startswith(("If ", "ElseIf ")):
                    if not line.endswith(" Then"):
                        raise AssertionError(f"Missing Then: {line}")
                    condition = line.split(" ", 1)[1][:-5]
                    body, position = self.parse(position + 1)
                    branches.append((condition, body))
                    line = self.lines[position]
                otherwise = []
                if line == "Else":
                    otherwise, position = self.parse(position + 1)
                if self.lines[position] != "EndIf":
                    raise AssertionError("Missing EndIf")
                nodes.append(("if", branches, otherwise))
            elif line.startswith("For "):
                variable, start, stop = line[4:].split(",")
                body, position = self.parse(position + 1)
                if self.lines[position] != "EndFor":
                    raise AssertionError("Missing EndFor")
                nodes.append(("for", variable, start, stop, body))
            elif line == "Return" or line.startswith(("Request ", "Disp ", "Text ", "Goto ", "Lbl ")) or ":=" in line:
                nodes.append(("statement", line))
            else:
                raise AssertionError(f"Unsupported statement: {line}")
            position += 1
        return nodes, position

    def run(self, answers):
        self.variables = {}
        self.outputs = []
        self.prompts = []
        self.popups = []
        self.answers = iter(answers)
        self.used = 0
        position = 0
        for _ in range(1000):
            try:
                self.execute(self.tree[position:])
                break
            except ProgramReturn:
                break
            except ProgramGoto as jump:
                position = self.labels[str(jump)]
        else:
            raise AssertionError("Too many jumps: possible infinite loop")
        return self

    def evaluate(self, expression):
        expression = expression.strip()
        replacements = {"=": "==", "^": "**", "&": "+"}
        tokens = tokenize.generate_tokens(io.StringIO(expression).readline)
        expression = tokenize.untokenize(
            (token.type, replacements.get(token.string, token.string))
            for token in tokens
        )
        environment = {
            "ln": math.log,
            "approx": float,
            "int": math.floor,
            "newList": TiList,
            "min": min,
            "max": max,
            "string": lambda value: format(value, ".12g"),
            **self.variables,
        }
        return eval(expression, {"__builtins__": {}}, environment)

    def store(self, target, value):
        match = re.fullmatch(r"([a-z]+)(?:\[(.+)\])?", target)
        if not match or match[1] not in self.locals:
            raise AssertionError(f"Invalid or undeclared target: {target}")
        if match[2]:
            self.variables[match[1]][self.evaluate(match[2])] = value
        else:
            self.variables[target] = value

    def execute(self, nodes):
        for node in nodes:
            if node[0] == "if":
                for condition, body in node[1]:
                    if self.evaluate(condition):
                        self.execute(body)
                        break
                else:
                    self.execute(node[2])
            elif node[0] == "for":
                for value in range(int(self.evaluate(node[2])), int(self.evaluate(node[3])) + 1):
                    self.store(node[1], value)
                    self.execute(node[4])
            else:
                line = node[1]
                if line == "Return":
                    raise ProgramReturn
                if line.startswith("Goto "):
                    raise ProgramGoto(line[5:])
                if line.startswith("Lbl "):
                    continue
                if line.startswith("Text "):
                    self.popups.append(self.evaluate(line[5:]))
                elif line.startswith("Request "):
                    match = re.fullmatch(r'Request (.+),([a-z]+),1,([a-z]+)', line)
                    if not match:
                        raise AssertionError(f"Invalid Request: {line}")
                    answer = next(self.answers)
                    self.prompts.append(self.evaluate(match[1]))
                    self.store(match[3], 0 if answer is None else 1)
                    if answer is not None:
                        self.store(match[2], answer)
                    self.used += 1
                elif line.startswith("Disp "):
                    payload = line[5:]
                    expressions = ast.parse("[" + payload + "]", mode="eval").body.elts
                    self.outputs.append(
                        tuple(self.evaluate(ast.unparse(part)) for part in expressions)
                    )
                else:
                    target, expression = line.split(":=", 1)
                    self.store(target, self.evaluate(expression))

    def result(self, label):
        return [row[1] for row in self.outputs if row[0] == label][-1]


class ThermodynamicsTests(unittest.TestCase):
    def run_program(self, answers):
        # Solver vectors keep their numbers; page-two solvers require More first.
        if len(answers) > 1 and answers[1] in (4, 5, 6, 7):
            answers = [answers[0], 8, *answers[1:]]
        program = BasicProgram().run(answers)
        self.assertEqual(program.used, len(answers), "Unused test inputs")
        for prompt in program.prompts:
            self.assertNotIn("\n", prompt, "TI Request shows only the first line")
            self.assertNotIn("\r", prompt)
            self.assertLessEqual(len(prompt), 28, f"Input prompt too wide: {prompt}")
        return program

    def run_legacy(self, answers):
        """Retain the original physics regressions through the new menus."""
        mode, *data = answers
        if mode == 1:
            mass, temp, steps, *path = data
            inputs = [2, 6, mass, temp, steps]
            position = 0
            for _ in range(steps):
                size = 3 if path[position] == 1 else 2
                inputs.extend(path[position:position + size])
                inputs.append(1)
                position += size
        elif mode == 2:
            moles, temp, vol, cv, steps, *path = data
            inputs = [2, 7, moles, temp, vol, 3, cv, steps]
            for position in range(0, len(path), 2):
                inputs.extend(path[position:position + 2])
                inputs.append(1)
        else:
            steps, *bodies = data
            inputs = [2, 3, 1, steps, *bodies, *([1] * steps)]
        return self.run_program(inputs + [0])

    def test_ice_to_steam_five_steps_and_reverse(self):
        heating = self.run_legacy(
            [1, 0.1, 263.15, 5, 1, 273.15, 2100, 2, 334000,
             1, 373.15, 4186, 2, 2256000, 1, 383.15, 2010]
        )
        cooling = self.run_legacy(
            [1, 0.1, 383.15, 5, 1, 373.15, 2010, 3, 2256000,
             1, 273.15, 4186, 3, 334000, 1, 263.15, 2100]
        )
        self.assertAlmostEqual(heating.result("Total Q (J)"), 304970)
        expected_entropy = 0.1 * (
            2100 * math.log(273.15 / 263.15) + 334000 / 273.15
            + 4186 * math.log(373.15 / 273.15) + 2256000 / 373.15
            + 2010 * math.log(383.15 / 373.15)
        )
        self.assertAlmostEqual(heating.result("System dS (J/K)"), expected_entropy)
        self.assertAlmostEqual(cooling.result("Total Q (J)"), -304970)
        self.assertAlmostEqual(cooling.result("System dS (J/K)"), -expected_entropy)
        self.assertEqual(heating.result("Final T (K)"), 383.15)
        self.assertEqual(cooling.result("Final T (K)"), 263.15)

    def test_stirling_cycle_state_chaining_and_first_law(self):
        program = self.run_legacy(
            [2, 1, 300, 0.01, 1.5 * R, 4, 1, 600, 3, 0.02, 1, 300, 3, 0.01]
        )
        expected_work = R * 300 * math.log(2)
        self.assertAlmostEqual(program.result("Total W by gas (J)"), expected_work)
        self.assertAlmostEqual(program.result("Total Q (J)"), expected_work)
        self.assertAlmostEqual(program.result("Total dU (J)"), 0)
        self.assertAlmostEqual(program.result("System dS (J/K)"), 0)
        self.assertAlmostEqual(program.result("Q-W-dU (J; expect 0)"), 0)
        self.assertEqual(program.result("Final/initial T"), 1)
        self.assertEqual(program.result("Final/initial V"), 1)
        self.assertAlmostEqual(program.result("Final P (Pa)"), R * 300 / 0.01)

    def test_constant_pressure_then_adiabatic_round_trip(self):
        program = self.run_legacy(
            [2, 1, 300, 0.01, 1.5 * R, 3, 2, 600, 4, 0.04, 4, 0.02]
        )
        self.assertAlmostEqual(program.result("Final T (K)"), 600)
        self.assertAlmostEqual(program.result("Final V (m^3)"), 0.02)
        self.assertAlmostEqual(program.result("Total W by gas (J)"), R * 300)
        self.assertAlmostEqual(program.result("Total Q (J)"), 2.5 * R * 300)
        self.assertAlmostEqual(program.result("Total dU (J)"), 1.5 * R * 300)
        self.assertAlmostEqual(program.result("System dS (J/K)"), 2.5 * R * math.log(2))
        self.assertAlmostEqual(program.result("Q-W-dU (J; expect 0)"), 0)
        work = [row[1] for row in program.outputs if row[0] == "Step W by gas (J)"]
        temperatures = [row[1] for row in program.outputs if row[0] == "Final T (K)"]
        self.assertGreater(work[1], 0)
        self.assertLess(work[2], 0)
        self.assertAlmostEqual(temperatures[1], 600 * 2 ** (-2 / 3))

    def test_calorimetry_with_three_bodies(self):
        program = self.run_legacy(
            [3, 3, 0.2, 4186, 293.15, 0.1, 4186, 353.15, 0.5, 900, 313.15]
        )
        weights = [0.2 * 4186, 0.1 * 4186, 0.5 * 900]
        temperatures = [293.15, 353.15, 313.15]
        expected = sum(w * t for w, t in zip(weights, temperatures)) / sum(weights)
        self.assertAlmostEqual(program.result("Equilibrium T (K)"), expected)
        self.assertAlmostEqual(program.result("Sum Q (J; expect 0)"), 0)
        self.assertAlmostEqual(
            program.result("Extension: total dS (J/K)"),
            sum(w * math.log(expected / t) for w, t in zip(weights, temperatures)),
        )
        self.assertGreater(program.result("Extension: total dS (J/K)"), 0)
        heats = [row[1] for row in program.outputs if row[0] == "Heat gained (J)"]
        self.assertGreater(heats[0], 0)
        self.assertLess(heats[1], 0)

    def test_equal_temperature_calorimetry(self):
        program = self.run_legacy([3, 2, 1, 1000, 300, 2, 500, 300])
        self.assertEqual(program.result("Equilibrium T (K)"), 300)
        self.assertEqual(program.result("Extension: total dS (J/K)"), 0)

    def test_cancel_at_every_prompt_does_not_reuse_previous_input(self):
        paths = [
            [2, 6, 0.1, 263.15, 3, 1, 273.15, 2100, 1, 2, 334000, 1, 3, 334000, 1],
            [2, 7, 1, 300, 0.01, 1, 4, 1, 600, 1, 2, 300, 1, 3, 0.02, 1, 4, 0.01, 1],
            [2, 3, 1, 2, 0.2, 4186, 293.15, 0.1, 4186, 353.15, 1, 1],
            [1, 1, 1, 200, 4.186, 20, 80],
            [1, 2, 100, -10, 1, 110, 3, 2, 2.1, 334, 4.186, 2256, 2.01, 1, 1, 1, 1, 1],
            [1, 4, 1, 1000, 90, 100],
            [1, 5, 1, 2, 30, 10, 60, 2, 0.5, 1],
        ]
        for path in paths:
            for position in range(len(path)):
                with self.subTest(path=path, position=position):
                    program = self.run_program(path[:position] + [None])
                    self.assertIn(("CANCELLED: Current question unfinished.",), program.outputs)
                    self.assertFalse(any(row[0] == "Review work in Calculator history." for row in program.outputs))

    def test_invalid_inputs_stop_with_visible_error(self):
        cases = [
            [3],
            [2, 9],
            [2, 6, 0, 300],
            [2, 6, 1, 0],
            [2, 6, 1, 300, 1.5],
            [2, 6, 1, 300, 0],
            [2, 6, 1, 300, 1, 0],
            [2, 6, 1, 300, 1, 1, -5, 1000],
            [2, 6, 1, 300, 1, 1, 350, 0],
            [2, 6, 1, 300, 1, 2, -100],
            [2, 7, -1, 300, 0.01, 1, 1],
            [2, 7, 1, 300, 0, 1, 1],
            [2, 7, 1, 300, 0.01, 3, 0, 1],
            [2, 7, 1, 300, 0.01, 1, 0.5],
            [2, 7, 1, 300, 0.01, 1, 1, 5],
            [2, 7, 1, 300, 0.01, 1, 1, 2, 0],
            [2, 7, 1, 300, 0.01, 1, 1, 4, -0.01],
            [2, 3, 1, 1],
            [2, 3, 1, 2, 1, -1],
        ]
        for answers in cases:
            with self.subTest(answers=answers):
                program = self.run_program(answers)
                self.assertTrue(program.outputs[-1][0].startswith("ERROR:"))
                self.assertFalse(any(row[0] == "Review work in Calculator history." for row in program.outputs))

    def test_heat_equation_unknowns_and_numeric_work(self):
        cases = [
            ([1, 1, 1, 200, 4.186, 20, 100, 0], "Heat into object (J)", 66976),
            ([1, 1, 2, 200, 4.186, 20, 16744, 0], "Final T (selected unit)", 40),
            ([1, 1, 3, 4.186, 20, 100, 66976, 0], "Mass (selected unit)", 200),
            ([1, 1, 4, 400, 115, 25, -28260, 0], "c (selected unit)", 0.785),
        ]
        for answers, label, expected in cases:
            with self.subTest(label=label):
                program = self.run_program(answers)
                self.assertAlmostEqual(program.result(label), expected)
        program = self.run_program(cases[0][0])
        self.assertIn(("dT = 100 - 20",), program.outputs)
        self.assertIn(("Q = 0.2 * 4186",), program.outputs)
        self.assertIn(("    * 80",), program.outputs)
        self.assertIn(
            "Q=m*c*dT = 0.2 * 4186 * 80 = 66976 J. Work uses kg and J/(kg K).",
            program.popups,
        )

    def test_automatic_five_step_water_paths(self):
        heating = self.run_program([1, 2, 100, -10, 1, 110, 3, 1, 1, 1, 1, 1, 1, 0])
        cooling = self.run_program([1, 2, 100, 110, 3, -10, 1, 1, 1, 1, 1, 1, 1, 0])
        self.assertEqual(heating.result("Automatic number of steps"), 5)
        self.assertEqual(cooling.result("Automatic number of steps"), 5)
        self.assertAlmostEqual(heating.result("Total Q (J)"), 304970)
        self.assertAlmostEqual(cooling.result("Total Q (J)"), -304970)
        self.assertIn(("dT = 0 - -10",), heating.outputs)
        self.assertIn(("Q = 0.1 * 334000",), heating.outputs)
        self.assertIn(("Add Q: 2100 + 33400",), heating.outputs)
        self.assertEqual(len(heating.popups), 5)
        self.assertIn("Q=33400 J. T stays constant.", heating.popups[1])
        heats = [row[1] for row in heating.outputs if row[0] == "Step Q (J)"]
        self.assertEqual(heats, [2100, 33400, 41860, 225600, 2010])

    def test_phase_boundaries_need_explicit_states(self):
        cases = [
            ([1, 2, 100, 0, 1, 0, 2, 1, 1, 0], 33400),
            ([1, 2, 100, 0, 2, 0, 1, 1, 1, 0], -33400),
            ([1, 2, 100, 100, 2, 100, 3, 1, 1, 0], 225600),
            ([1, 2, 100, 100, 3, 100, 2, 1, 1, 0], -225600),
            ([1, 2, 100, 20, 2, 20, 2, 1, 0], 0),
        ]
        for answers, expected in cases:
            with self.subTest(answers=answers):
                program = self.run_program(answers)
                self.assertAlmostEqual(program.result("Total Q (J)"), expected)
                expected_steps = 0 if expected == 0 else 1
                self.assertEqual(program.result("Automatic number of steps"), expected_steps)

    def test_custom_water_constants_request_only_needed_values(self):
        sensible = self.run_program([1, 2, 100, 20, 2, 80, 2, 2, 4.2, 1, 0])
        self.assertAlmostEqual(sensible.result("Total Q (J)"), 25200)
        self.assertEqual(sum(p.endswith("c (J/g/C)?") for p in sensible.prompts), 1)
        self.assertIn("S1 Water c (J/g/C)?", sensible.prompts)
        melting = self.run_program([1, 2, 100, 0, 1, 0, 2, 2, 330, 1, 0])
        self.assertAlmostEqual(melting.result("Total Q (J)"), 33000)
        self.assertFalse(any(p.endswith("c (J/g/C)?") for p in melting.prompts))
        self.assertIn("S1 Melt/freeze L (J/g)?", melting.prompts)

    def test_school_unit_mixing_and_unknown_specific_heat(self):
        mixed = self.run_program(
            [1, 3, 1, 2, 200, 4.186, 20, 100, 4.186, 80, 1, 1, 0]
        )
        self.assertAlmostEqual(mixed.result("Equilibrium T (selected unit)"), 40)
        heats = [row[1] for row in mixed.outputs if row[0] == "Heat gained (J)"]
        self.assertEqual(heats, [16744, -16744])
        self.assertIn(("Tf(C) = 313.15 - 273.15",), mixed.outputs)
        unknown = self.run_program(
            [1, 3, 2, 2, 25, 2, 450, 4.186, 10, 400, 115, 1, 1, 0]
        )
        self.assertAlmostEqual(unknown.result("Unknown c (selected unit)"), 0.784875)
        self.assertAlmostEqual(unknown.result("Sum Q (J; expect 0)"), 0)
        self.assertIn(("c = -28255.5 /",), unknown.outputs)
        self.assertIn(("(0.4 * -90)",), unknown.outputs)

    def test_phase_heat_can_feed_heater_without_reentry(self):
        program = self.run_program(
            [1, 2, 100, -10, 1, 110, 3, 1, 1, 1, 1, 1, 1, 2, 1, 1, 50, 1000, 0]
        )
        self.assertAlmostEqual(program.result("Heating time (s)"), 609.94)
        self.assertAlmostEqual(program.result("Electrical energy P*t (J)"), 609940)
        self.assertAlmostEqual(program.result("Heat not delivered (J)"), 304970)
        self.assertIn(("t = 304970 /",), program.outputs)
        self.assertNotIn("Heat needed (J)?", program.prompts)

    def test_heater_power_and_delivered_heat(self):
        power = self.run_program([1, 4, 2, 54000, 90, 60, 0])
        heat = self.run_program([1, 4, 3, 90, 1000, 60, 0])
        self.assertAlmostEqual(power.result("Heater power (W)"), 1000)
        self.assertAlmostEqual(heat.result("Heat delivered to object (J)"), 54000)
        self.assertAlmostEqual(heat.result("Heat not delivered (J)"), 6000)

    def test_menu_resets_unrelated_saved_heat(self):
        program = self.run_program(
            [1, 1, 1, 200, 4.186, 20, 100, 1,
             3, 1, 2, 100, 4.186, 20, 100, 4.186, 20, 1, 1, 1,
             8, 4, 1, 1000, 100, 100, 0]
        )
        self.assertAlmostEqual(program.result("Heating time (s)"), 10)
        self.assertIn("Heat needed (J)?", program.prompts)
        self.assertNotIn("1Use last Q 2Enter new Q", program.prompts)

    def test_layered_conduction_work_and_interface_temperatures(self):
        program = self.run_program([1, 5, 2, 2, 30, 10, 60, 2, 0.5, 5, 0.1, 1, 1, 0])
        self.assertAlmostEqual(program.result("Total R (K/W)"), 0.27)
        self.assertAlmostEqual(program.result("Heat rate hot to cold (W)"), 20 / 0.27)
        self.assertAlmostEqual(program.result("Heat transferred (J)"), 1200 / 0.27)
        exits = [row[1] for row in program.outputs if row[0] == "Exit T (selected unit)"]
        self.assertAlmostEqual(exits[0], 30 - 20 / 0.27 * 0.02)
        self.assertAlmostEqual(exits[1], 10)
        self.assertIn(("R = 0.02 /",), program.outputs)
        self.assertIn(("(0.5 * 2)",), program.outputs)

    def test_gas_school_units_and_preset_cv(self):
        program = self.run_program([1, 7, 1, 26.85, 10, 1, 1, 3, 20, 1, 0])
        self.assertAlmostEqual(program.result("Final T (K)"), 300)
        self.assertAlmostEqual(program.result("Final V (selected unit)"), 20)
        self.assertAlmostEqual(program.result("Total W by gas (J)"), R * 300 * math.log(2))
        self.assertIn(("Vf/Vi = 0.02 / 0.01",), program.outputs)
        self.assertAlmostEqual(program.result("Cv (J/mol/K)"), 1.5 * R)

    def test_invalid_new_model_inputs(self):
        cases = [
            [1, 1, 3, 4.186, 20, 20, 100],
            [1, 1, 3, 4.186, 20, 80, -100],
            [1, 1, 2, 100, 4.186, -273.15],
            [1, 2, 100, 5, 1, 10, 2],
            [1, 2, 100, 20, 2, 90, 3],
            [1, 3, 2, 2, 25, 2, 450, 4.186, 10, 400, 25],
            [1, 3, 2, 2, 120, 2, 450, 4.186, 10, 400, 115],
            [1, 4, 1, -100],
            [1, 4, 1, 100, 101],
            [1, 4, 1, 100, 0],
            [1, 4, 2, 100, 100, 0],
            [1, 5, 1, 2, 10, 30],
            [1, 5, 1, 2, 30, 10, 60, 0, 0.5],
        ]
        for answers in cases:
            with self.subTest(answers=answers):
                program = self.run_program(answers)
                self.assertTrue(any(str(row[0]).startswith("ERROR:") for row in program.outputs))
                self.assertFalse(any(row[0] == "Review work in Calculator history." for row in program.outputs))

    def test_cancel_after_answer_keeps_completed_work(self):
        program = self.run_program([1, 1, 1, 200, 4.186, 20, 100, None])
        self.assertAlmostEqual(program.result("Heat into object (J)"), 66976)
        self.assertEqual(program.outputs[-1], ("Stopped. Completed work is in history.",))

    def test_main_options_are_inside_the_input_dialog(self):
        program = self.run_program([1, 8, 9, 0])
        units, first, second, back = program.prompts
        self.assertIn("1 g/C/L", units)
        self.assertIn("2 kg/K/m3", units)
        for choice in ("1Heat", "2Water", "3Mix", "8More", "0End"):
            self.assertIn(choice, first)
        for choice in ("4Time", "5Wall", "6Path", "7Gas", "9Back"):
            self.assertIn(choice, second)
        self.assertEqual(back, first)

    def test_page_two_navigation_and_cancellation(self):
        for answers in ([1, 8, None], [1, 8, 9, None]):
            with self.subTest(answers=answers):
                program = self.run_program(answers)
                self.assertIn(("CANCELLED: Current question unfinished.",), program.outputs)
        # Choosing an option that is not on the visible page must not start a solver.
        for answers in ([1, 8, 1], [1, 9], [1, 8, 8]):
            with self.subTest(answers=answers):
                program = self.run_program(answers)
                self.assertTrue(program.outputs[-1][0].startswith("ERROR:"))
        for choice in (4, 5, 6, 7):
            with self.subTest(hidden_choice=choice):
                program = BasicProgram().run([1, choice])
                self.assertTrue(program.outputs[-1][0].startswith("ERROR:"))

    def test_heat_and_heater_dialogs_explain_choices_without_history(self):
        program = self.run_program(
            [1, 1, 1, 200, 4.186, 20, 100, 2, 1, 1, 50, 1000, 0]
        )
        self.assertIn("1Q 2FinalT 3Mass 4SpecHeat", program.prompts)
        self.assertIn("1Time 2Power 3Heat", program.prompts)
        self.assertIn("Saved Q (J): 66976", program.popups)
        self.assertIn("1Use last Q 2Enter new Q", program.prompts)
        self.assertIn("Initial T (C)?", program.prompts)
        self.assertIn("Final T (C)?", program.prompts)
        self.assertIn("1New 2Heater 0Exit", program.prompts)

    def test_body_layer_and_gas_dialogs_identify_current_context(self):
        mixed = self.run_program(
            [1, 3, 1, 2, 200, 4.186, 20, 100, 4.186, 80, 1, 1, 0]
        )
        self.assertIn("Body 1 Mass (g)?", mixed.prompts)
        self.assertIn("Body 2 initial T (C)?", mixed.prompts)
        self.assertIn("1FinalT 2SpecificHeat", mixed.prompts)
        wall = self.run_program([1, 5, 1, 2, 30, 10, 60, 2, 0.5, 1, 0])
        self.assertIn("Hot side T (C)?", wall.prompts)
        self.assertIn("Cold side T (C)?", wall.prompts)
        self.assertIn("Layer 1 thick (cm)?", wall.prompts)
        gas = self.run_program([1, 7, 1, 26.85, 10, 1, 1, 3, 20, 1, 0])
        self.assertIn("1FixV 2FixP 3FixT 4NoHeat", gas.prompts)
        self.assertIn("Step 1 final Volume (L)?", gas.prompts)


if __name__ == "__main__":
    unittest.main()
