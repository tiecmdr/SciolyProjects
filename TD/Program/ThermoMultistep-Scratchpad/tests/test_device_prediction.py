"""Exercise prediction and 2027 Thermodynamics B rules 4.a, 4.c, and 4.e."""

from pathlib import Path
import unittest
from unittest.mock import patch

import test_thermo


SOURCE = Path(__file__).resolve().parents[2] / "ThermoDevicePrediction.tibasic"


class PredictionProgram(test_thermo.BasicProgram):
    @staticmethod
    def assert_header(lines):
        if lines[:2] != ["Define thermopredict()=", "Prgm"] or lines[-1] != "EndPrgm":
            raise AssertionError("Invalid prediction program wrapper")


class DevicePredictionTests(unittest.TestCase):
    def run_program(self, answers):
        with patch.object(test_thermo, "SOURCE", SOURCE):
            program = PredictionProgram().run(answers)
        self.assertEqual(program.used, len(answers))
        for prompt in program.prompts:
            self.assertNotIn("\n", prompt)
            self.assertLessEqual(len(prompt), 28)
        self.assertEqual(
            program.prompts,
            [
                "T start (C)?",
                "T room (C)?",
                "P Lamp wattage (W)?",
                "h table to bulb bottom (cm)?",
            ][:len(answers)],
        )
        return program

    def test_supplied_equation_for_all_six_experiments(self):
        # Expected equation outputs, not the measured final temperatures.
        cases = [
            ([17.4, 19.4, 125, 44.5], 43.075),
            ([18.7, 19.6, 125, 40.0], 46.97),
            ([18.1, 19.8, 100, 40.0], 37.61),
            ([24.9, 20.1, 100, 45.0], 39.21),
            ([21.7, 20.1, 125, 50.0], 42.72),
            ([23.3, 20.2, 100, 50.0], 34.87),
        ]
        for answers, expected in cases:
            with self.subTest(answers=answers):
                program = self.run_program(answers)
                self.assertAlmostEqual(program.result("Predicted final (C)"), expected)
                self.assertAlmostEqual(
                    program.result("Predicted rise (C)"), expected - answers[0]
                )
                warnings = [text for text in program.popups if "WARNING" in text]
                self.assertEqual(
                    warnings,
                    ["WARNING: Non-rule bulb height."] if answers[3] == 44.5 else [],
                )
                self.assertTrue(program.popups[-1].startswith("Final C: "))

    def test_temperatures_are_not_limited_to_experimental_values(self):
        for answers in (
            [18, 24, 100, 50],
            [20, 21, 100, 45],
            [25, 20, 100, 45],
            [10, 15, 125, 40],
        ):
            with self.subTest(answers=answers):
                program = self.run_program(answers)
                self.assertFalse(any("WARNING" in text for text in program.popups))
                start, room, power, height = answers
                self.assertAlmostEqual(
                    program.result("Predicted final (C)"),
                    start + 0.36 * power - 0.65 * height + 0.30 * (room - start) + 9,
                )

    def test_rule_power_range_includes_both_endpoints(self):
        for power in (99, 100, 110, 125, 126):
            with self.subTest(power=power):
                program = self.run_program([18, 24, power, 50])
                self.assertEqual(
                    "WARNING: Lamp not 100-125 W." in program.popups,
                    power < 100 or power > 125,
                )
                self.assertAlmostEqual(
                    program.result("Predicted final (C)"), 0.36 * power - 3.7
                )

    def test_rule_height_ranges_and_increments(self):
        for height in (39, 40, 44.5, 45, 50, 51, 55, 60, 65, 66):
            with self.subTest(height=height):
                program = self.run_program([18, 24, 100, height])
                legal = 40 <= height <= 65 and height == int(height)
                self.assertEqual(
                    "WARNING: Non-rule bulb height." in program.popups, not legal
                )
                self.assertEqual(
                    "Height valid: State/Nat only." in program.popups, height == 55
                )
                self.assertEqual(
                    "Height valid: Nationals only." in program.popups,
                    legal and height not in (40, 45, 50, 55),
                )
                self.assertAlmostEqual(
                    program.result("Predicted final (C)"), 64.8 - 0.65 * height
                )

    def test_phase_change_prediction_is_flagged_not_clamped(self):
        program = self.run_program([20, 20, 500, 40])
        self.assertIn("WARNING: Not liquid-water T.", program.popups)
        self.assertAlmostEqual(program.result("Predicted final (C)"), 183)

    def test_invalid_inputs_stop_without_prediction(self):
        for answers in (
            [-1],
            [100],
            [20, -273.15],
            [20, 20, 0],
            [20, 20, -100],
            [20, 20, 100, 0],
            [20, 20, 100, -40],
        ):
            with self.subTest(answers=answers):
                program = self.run_program(answers)
                self.assertTrue(program.popups[-1].startswith("ERROR:"))
                self.assertNotIn("finalt", program.variables)

    def test_cancellation_at_each_prompt(self):
        answers = [20, 20, 100, 45]
        for index in range(4):
            with self.subTest(index=index):
                program = self.run_program(answers[:index] + [None])
                self.assertEqual(program.popups[-1], "Prediction cancelled.")
                self.assertNotIn("finalt", program.variables)

    def test_paste_body_preserves_source_statements(self):
        source = SOURCE.read_text(encoding="ascii")
        expected = [line.strip() for line in source.splitlines()[2:-1] if line.strip()]
        paste = SOURCE.with_name("ThermoDevicePrediction_paste.txt").read_text(
            encoding="ascii"
        )
        self.assertNotIn("\n", paste)
        self.assertEqual(test_thermo.ImportFormatTests.split_statements(paste), expected)


if __name__ == "__main__":
    unittest.main()
