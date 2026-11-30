# Science Olympiad Division B: Thermodynamics

**One program, `thermo()`, with seven guided question types.** The student
chooses the question, enters the known values, and reviews the formula,
numerical substitutions, units, intermediate results and answer.
No separate programs are needed for the different solvers.

This is a study/written-problem aid, not a word-problem reader or a complete
event study guide. It does not automatically decide which physical model fits.
Check the current season's official rules, clarifications and tournament
restrictions before using a programmable/CAS calculator or stored programs.
The [official Division B event page](https://www.soinc.org/thermodynamics-b)
states that the current Rules Manual takes precedence.

## Student quick start

1. Open the installed `thermo.tns` document's Calculator page. Enter `thermo()`.
2. Choose **1: School units** for grams and Celsius, or **2: SI units**
   for kilograms and kelvin. Keep that choice for the whole session.
3. Choose **1: Heat**, **2: Water** or **3: Mix**. For questions **4-7**,
   enter **8: More**, then the question number. **9: Back** returns to the
   first menu page. The input dialog itself lists the current page's options;
   you do not need to read behind the popup. Read each prompt's units.
4. Read the worked summary in each popup and press **OK/Enter**.
   At the step/body/layer review dialog, enter **1** to continue or **0** to stop.
   Cancel at an input or worked-summary dialog also stops the program.
   Earlier completed answers remain in history.
5. After the answer, choose **1** for another question or **0** to exit.
   When offered, **2** carries that answer's heat into the heater solver.

The full, longer worked solution is saved in Calculator history. Choose
**0: Exit** before scrolling it: an open input dialog can prevent scrolling
the underlying Calculator page. The popups show the key calculation while
the program is running.

Choice dialogs include short numbered labels inside the popup, including
unit choices, the main menu, the unknown to solve for, phase choices and gas
processes. Value dialogs identify initial versus final temperature and the
current body, layer or step. Before the saved-heat choice, a separate popup
shows the actual heat value being reused.

The main menu has two short, single-line pages:

```text
1Heat 2Water 3Mix 8More 0End
4Time 5Wall 6Path 7Gas 9Back
```

**Time** means heater time/power/heat; **Path** means custom heat/phase steps.
**0End** exits. Submenus abbreviate specific heat as **SpecHeat**, final
temperature as **FinalT**, freezing/condensing as **Frz/cond**, and monatomic
gas as **Mono**. Gas choices **FixV**, **FixP**, **FixT** and **NoHeat** mean
constant volume, constant pressure, constant temperature and adiabatic.

TI's `Request` dialogs showed only the first line of the previous multiline
prompts. Input labels now use a single line, with the menu split to avoid a
wide popup. This does not depend on multiline rendering.
Keep `thermo_paste.txt` as a single physical line when importing.

The guided program still starts with `thermo()` and takes no arguments.
TI-BASIC supports values supplied as call arguments or requested in dialogs,
not terminal-style inline interactive input. Command-style calls can be faster
for repeated calculations, but require remembering argument order and units.
For student use, the guided dialogs keep the choices and units visible.

Invalid physical data produce an error instead of a completed answer.
Run `thermo()` again to correct the input. To change the unit system,
exit and start a new session.

| Number | Choose this when the question asks... | What the program does |
| --- | --- | --- |
| 1 | How much heat? What final temperature, mass or specific heat? | Rearranges `Q = m*c*(Tf-Ti)` for the selected unknown and shows the temperature change and substituted calculation. One phase only. |
| 2 | How much heat takes ice/water/steam from one state to another? | Automatically builds up to five warming/cooling and melting/boiling/freezing/condensing steps. Adds the heat from each step. |
| 3 | What happens when materials are mixed? What is an unknown material's specific heat? | Uses heat lost = heat gained for two or more bodies. Can find common final temperature or one unknown specific heat from measured final temperature. |
| 4 | How long does heating take? What power is needed? How much heat is delivered? | Combines heat, watts, seconds and percentage efficiency. Can reuse heat from question 1 or 2, a custom heat path, or a previous heater calculation. |
| 5 | How much heat crosses a wall made of several layers? | Calculates each thermal resistance, total resistance, heat-flow rate, heat transferred and interface temperatures. |
| 6 | The problem gives a custom sequence or a different substance. | Lets the student specify each temperature or full-mass phase-change step. Supports heating and cooling. |
| 7 | The problem gives a sequence of ideal-gas processes. | Carries temperature, volume and pressure forward and shows heat, work, internal-energy and entropy changes. Advanced extension. |

## Read the units

| Quantity | School units (choice 1) | SI units (choice 2) |
| --- | --- | --- |
| Mass | g | kg |
| Temperature | degrees C | K |
| Specific heat `c` | J/(g C), e.g. water `4.186` | J/(kg K), e.g. water `4186` |
| Latent heat `L` when entered | J/g, e.g. melting ice `334` | J/kg, e.g. melting ice `334000` |
| Gas volume | L | m^3 |
| Wall thickness | cm | m |

**In both choices:** heat/energy is J; time is seconds; power is W;
wall area is m^2; conductivity is W/(m K); amount of gas is mol;
**molar gas** `Cv` is J/(mol K); calculated gas pressure is Pa.
Efficiency is entered as a percentage: **80**, not **0.8**, means 80%.
No Fahrenheit option is included.

Enter finite real numbers or numeric expressions, without attached TI unit
objects or undefined variables. Internal calculations use SI:
`kg = g/1000`, `K = C+273.15`, `cSI = cSchool*1000`,
`LSI = LSchool*1000`, `m^3 = L/1000`, and `m = cm/100`.
The displayed substitutions use these converted values, with SI unit labels.
Temperature differences have the same numerical size in Celsius and kelvin.
Ratios and logarithms of temperature always use kelvin.

`Q > 0` means heat enters the object; `Q < 0` means heat leaves it.
Gas work is positive when the gas does work: `dU = Q - W`.
Do not take the absolute value of cooling heat when using the heat equation.

## Practice questions and worked answers

### 1. Heat water: one equation, multiple steps

**Question:** How much heat warms 200 g of water from 20 C to 100 C,
without boiling? Use `c = 4.186 J/(g C)`.

Choose school units, question **1**, then **1: Find Q**.
Enter mass **200**, specific heat **4.186**, initial temperature **20**,
and final temperature **100**.

The worked output includes:

```text
Work uses kg and J/(kg K).
m (kg)                  0.2
c (J/kg/K)              4186
1) dT = Tf - Ti
dT = 100 - 20
Temperature change      80
2) Q = m*c*dT
Q = 0.2 * 4186
    * 80
Heat into object (J)    66976
```

**Answer:** `66976 J`. Reaching 100 C as liquid does not by itself
include the energy to turn it into steam.

To solve the reverse kind of question, choose **2: Find final T**.
For 200 g of water initially at 20 C receiving **16744 J**, the program
shows `dT = Q/(m*c)` and `Tf = Ti+dT`, giving **40 C**.

### 2. Ice to steam: automatic five-step solution

**Question:** At about 1 atm, how much heat takes 100 g of ice at -10 C
to steam at 110 C?

Choose school units and question **2**. Enter:
mass **100**, initial temperature **-10**, initial state **1: ice**,
final temperature **110**, final state **3: steam**, and
**1: Standard water constants**.

The program chooses the steps; the student does not need to count them first.
Enter **1** after reviewing each step.

| Automatically selected step | Work in SI | Heat |
| --- | --- | --- |
| Warm ice to 0 C | `0.1*2100*(0-(-10))` | 2,100 J |
| Melt ice at 0 C | `0.1*334000` | 33,400 J |
| Warm water to 100 C | `0.1*4186*(100-0)` | 41,860 J |
| Boil water at 100 C | `0.1*2256000` | 225,600 J |
| Warm steam to 110 C | `0.1*2010*(110-100)` | 2,010 J |

**Answer:** `304970 J = 304.97 kJ`. The program shows each addition to
the running total. Temperature stays constant during each phase change.
For steam at 110 C cooling to ice at -10 C, it reverses the steps and
returns **-304970 J**.

At **0 C**, choose ice or liquid explicitly. At **100 C**, choose liquid
or steam explicitly. For example, 100 g of ice at 0 C becoming liquid at
0 C needs **33400 J**, even though the temperature does not change.
These are pure-state endpoints, not partially melted/boiled mixtures.

If the problem gives different constants, choose **2: Constants from your
question**. It asks only for constants needed by the generated steps, using
the selected specific-heat and latent-heat units.
Transition temperatures remain 0 C and 100 C; use question 6 for other
substances or other transition temperatures.

### 3. Reuse that heat to find heating time

**Question:** A 1000 W heater delivers 50% of its electrical energy to the
100 g ice-to-steam sample above. How long does the process take?

After question 2's answer, choose **2: Use this Q in heater solver**.
Choose **1: Find time**, **1: Use saved Q**, efficiency **50**, and power **1000**.

```text
Efficiency fraction = 50/100 = 0.5
t = Q/(efficiency*P)
t = 304970 / (0.5*1000)
t = 609.94 s = 10.1657 min
Electrical energy = P*t = 609940 J
```

The heater assumes constant effective efficiency over the entire process.
Negative heat from a cooling path is rejected: a heater is not a cooler.
Starting an unrelated question clears the saved heat so it cannot silently
reuse the wrong problem's answer.

### 4. Mix hot and cold water

**Question:** Mix 200 g of water at 20 C with 100 g at 80 C in an insulated
container with negligible heat capacity. Find final temperature and heat exchanged.

Choose school units, question **3**, **1: Find final temperature**, and
**2** bodies. For body 1 enter **200**, **4.186**, **20**; for body 2 enter
**100**, **4.186**, **80**.

The program finds each `m*c` and `m*c*Ti`, then shows
`Tf = sum(m*c*Ti)/sum(m*c)`. It calculates this in kelvin and shows the
conversion back to Celsius. **Answer:** **40 C**.
Body 1 gains **16744 J**; body 2 loses **16744 J**.
Their sum is zero, checking conservation of energy.

Include a container as another body when its mass, specific heat and
initial temperature are given. Do not use this solver if ice melts or
water boils during mixing.

### 5. Find an unknown material's specific heat

**Question:** A 400 g sample at 115 C is placed in 450 g of water at 10 C.
The insulated system reaches 25 C. Find the sample's specific heat.
Ignore container heat capacity; use water `c = 4.186 J/(g C)`.

Choose school units, question **3**, **2: Find unknown specific heat**,
**2** bodies, measured final temperature **25**, and unknown-c body **2**.
Body 1: **450**, **4.186**, **10**. Body 2: mass **400**, initial T **115**.
No specific heat is requested for body 2.

```text
Water gains Q = 0.45*4186*(25-10) = 28255.5 J
Sample Q = -28255.5 J
Sample dT = 25-115 = -90
c = -known Q/(m*dT)
c = -28255.5/(0.4*(-90))
c = 784.875 J/(kg K) = 0.784875 J/(g C)
```

**Answer:** approximately **0.785 J/(g C)**.
The final measured temperature must be consistent with a positive inferred
specific heat; a zero temperature change cannot determine that unknown.

### 6. Heat through a two-layer wall

**Question:** A wall has area 2 m^2 and surfaces at 30 C and 10 C.
Layer 1 is 2 cm thick with `k = 0.5 W/(m K)`.
Layer 2 is 5 cm thick with `k = 0.1 W/(m K)`.
Find heat transferred in 60 seconds under steady conditions.

Choose school units, **8: More**, question **5**, **2** layers, area **2**, hot T **30**,
cold T **10**, duration **60**. Enter layer 1 as **2**, **0.5** and
layer 2 as **5**, **0.1**.

```text
R1 = L1/(k1*A) = 0.02/(0.5*2) = 0.02 K/W
R2 = L2/(k2*A) = 0.05/(0.1*2) = 0.25 K/W
Rtotal = 0.27 K/W
Heat rate = (30-10)/0.27 = 74.0741 W
Q = rate*time = 74.0741*60 = 4444.44 J
Interface T = 30 - rate*R1 = 28.5185 C
```

The final layer's exit temperature is 10 C, a useful check.

## Advanced/custom paths and physical limits

Enter **8: More** to reach questions **4-7** from the main menu.
Question **6** retains custom heating and phase-change sequences. Enter mass,
initial temperature and number of steps, then choose **1** for a temperature
change, **2** for melting/boiling, or **3** for freezing/condensing.
Choose the correct `c` for each phase and positive `L` for each full-mass
transition. The student must place phase boundaries correctly.

Question **7** retains constant-volume, quasi-static constant-pressure,
reversible constant-temperature and reversible adiabatic gas processes.
It offers monatomic `Cv = 1.5R`, diatomic `Cv = 2.5R`, or a given molar `Cv`.
These are idealized constant heat capacities, not universal gas values.
If initial pressure rather than volume is given, first find `V = n*R*T/P`
with consistent SI units. The program uses `R = 8.31446261815324 J/(mol K)`.

For the original four-step cycle, choose SI units, **8: More**, question 7, `n = 1`,
initial T **300**, V **0.01**, **1: Monatomic**, and **4** steps:
constant-volume to **600 K**, constant-temperature to **0.02 m^3**,
constant-volume to **300 K**, constant-temperature to **0.01 m^3**.
Net heat and work are both approximately **1728.944 J**, and total `dU`
and system entropy change are zero. Both final/initial state ratios are 1.
Net heat is not total positive heat input; do not use it as the denominator
of engine efficiency.

Model limits:

- Heat paths use fixed mass, constant `c` within each phase, and complete
  equilibrium phase changes. Partial phase mixtures and ice-in-water
  equilibrium are not solved automatically.
- Mixing assumes no phase changes, reactions, work or heat leaks.
- The heater is an energy/time model, not a calibrated prediction model for
  the event's lamp/device. Actual heat losses may vary with temperature.
- Wall layers have the same area, steady one-dimensional conduction and no
  contact or air-film resistance. Convection and radiation are not included.
- Gas paths are closed ideal gases with constant molar `Cv` and only
  pressure-volume work. Entropy extensions use kelvin and report system
  entropy changes, not automatically system-plus-surroundings entropy.

## Coach setup: create the calculator document

`thermo.tibasic` is the readable TI-BASIC source.
**Use `thermo_paste.txt` for desktop copy/paste.** It contains only the program
body, with explicit `:` statement separators and no blank lines. Neither
file is a transferable `.tns` document.
The paste file is deliberately **one physical line**, with no line breaks
and no leading/trailing separator. Notepad word wrap may display it on many
screen lines; that does not change its contents.
Use TI-Nspire CX CAS desktop software to install it once for the students:

1. Create a document and insert **Program Editor > New**. Name the program
   `thermo`, select type **Program**, and library access **None**.
2. Open `thermo_paste.txt` in Notepad, press **Ctrl+A**, then **Ctrl+C**.
   Paste it between the editor's existing `Prgm` and `EndPrgm` lines.
   The paste file already excludes the wrapper; copy the entire file.
   When replacing an earlier attempt, delete the old body first, retaining
   exactly one `Define thermo()=`, `Prgm`, and final `EndPrgm`.
3. Select **Check Syntax & Store > Check Syntax & Store** (`Ctrl+B`).
4. Add a Calculator page in the **same problem** and run `thermo()`.
   Run the school-unit examples above before distributing the document.
5. Save as `thermo.tns` and transfer the document to each handheld with
   TI-Nspire's document-transfer tools. Leave the Calculator page ready.

The body can also be entered in the handheld's Program Editor, but desktop
copy/paste is easier for this larger program. Commands can be typed or inserted
from the Catalog; use TI's assignment/store operator for `:=` when typing.
Only `thermo()` is a user-facing program; no companion library or Python
interpreter is required on the calculator.

### If the syntax checker stops at the second Local line

Combining the first two declarations with `:` moved the reported error to the
third declaration in the observed import. A subsequent colon-plus-CRLF paste
created empty statement boxes between every declaration. The paste-ready file
therefore uses **colons only between statements, with no real line breaks**.
Do not add newlines or a trailing colon to it. Clear the entire previous body,
including empty boxes, before pasting into the existing program template.
Assignment `:=` and colons inside displayed text are unchanged.

### If the checker reports Missing ( at an efficiency declaration

`eff()` is a built-in TI financial function, so it cannot be used as the
program's efficiency variable. The source now uses `heff` consistently.
Reopen the regenerated `thermo_paste.txt` and replace the entire old body;
renaming only the declaration would leave conflicting references in formulas.

## Development verification

After editing `thermo.tibasic`, run `python -B prepare_import.py` to regenerate
`thermo_paste.txt`. The source remains the single place to edit the program.
Run `python -B -m unittest discover -s tests -v` from this directory.
The standard-library harness executes the numeric/control-flow subset of
the actual source. It covers the original physics, new question families,
unit conversion, explicit phase boundaries, numerical substitutions,
saved-heat chaining, cancellation and invalid inputs. It also checks
More/Back navigation and that emitted input prompts are single-line and
no longer than 28 characters in the exercised scenarios.
Import-format tests check explicit separators, preserved assignments/strings,
and that the generated paste body matches the source exactly.

This is **not a TI OS emulator**. Native tokenization, CAS expression behavior,
popup wrapping/cancellation, screen layout and handheld execution still require TI's **Check Syntax & Store**
and a desktop-software or device run. No generated `.tns` or hardware
verification is included.

TI references:
[Program Editor and storage](https://education.ti.com/html/eguides/nspire/eg_nspire/en/content/eg_progeditor/m_progeditor/pr_defining_a_program_or_function.HTML),
[Request and cancellation status](https://education.ti.com/html/webhelp/EG_TINspireCode/EN/Subsystems/RG_NspireCAS_EN/Content/M_RefGuide/RG_alpha_R.htm).
