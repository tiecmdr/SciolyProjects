# TD Device Design: Maximize Heat Collection

**Current build: section 12.** The collector now uses a finite-source ellipsoid,
with **10 mm more cup-relative depth**, not the previous 250 mm parallel-ray
parabola. Sections 6-7 and 10-11 retain the earlier prototype analysis and
dimensions for comparison; their old collector dimensions/templates are
superseded by section 12. The Cup remains unchanged.

## 1. Requirements: 2027 Science Olympiad Division B Thermodynamics

**Primary source:** `Science_Olympiad_Div_B_Rules_2027.pdf`, Thermodynamics B, printed pages B56-B58 (PDF pages 61-63), supplied at `C:\Users\junykim\OneDrive\ObsidianValut\ScienceOlympiad\General Information`.

The requirements below summarize the rulebook; they do not replace it. The current official rules, corrections, clarifications, General Rules, and Building Policy govern competition. Confirm tournament-specific changes before building for an event.

### 1.1 Mandatory construction parameters

| Parameter | Requirement | Rule |
| --- | --- | --- |
| Purpose | Collect energy from the supervisor's lamp to increase the temperature of initially room-temperature water. | 3.a |
| Maximum assembled size | The entire device **including the cup of water**, in its testing configuration, must fit inside a **300 x 300 x 300 mm cube**. Include insulation, reflectors, feet, fasteners, covers, and attachments. | 3.d |
| Water container | Accept the supervisor-provided **9 oz disposable plastic party cup**, with practical insertion and removal access. Do not substitute a team container. | 3.c; 4.g |
| Water isolation | Device components may extend inside the cup, but **nothing belonging to the device may touch the water**. Add nothing to the water. | 3.e |
| Prohibited hazardous materials | No hazardous construction materials, including asbestos, mineral wool, or fiberglass. Use of these materials prevents device setup, modification, and testing. | 3.b.i, iii |
| Other prohibited components | No thermometers, probes, commercially available thermoses or coolers, or vacuum-sealed devices. | 3.b.ii |
| Energy sources | No onboard energy source to assist heating, including electrical components, battery heaters, or chemical reactions. The supervisor may require disassembly to inspect construction. | 3.f |
| Initial temperature | No device part may start significantly above or below room temperature. | 3.g |
| Student construction knowledge | Competitors must explain the device's design, construction, and operation under the Building Policy. | 3.h |

### 1.2 Supervisor-provided test conditions

| Parameter | Rulebook value | Design consequence |
| --- | --- | --- |
| Lamp | Downward-facing clamp lamp with metal reflector; **100-125 W**, untinted heat bulb; not LED, halogen, or ceramic. | Use representative equipment in practice; electrical wattage is not the radiant power absorbed by the water. |
| Height reference | Height is measured from the **Testing Surface to the bottommost point of the bulb**. | Do not interpret bulb height as distance above the collector rim or as the exact emitting-source position. |
| Regionals bulb heights | **400, 450, or 500 mm** above the Testing Surface. | Characterize all three heights. |
| States bulb heights | **400, 450, 500, or 550 mm** above the Testing Surface. | Include the additional high-source condition. |
| Nationals bulb heights | **400-650 mm**, in **10 mm increments**, above the Testing Surface. | A fixed-focus design must tolerate a substantially larger source-height range. |
| Lamp stand clearance | Protruding stand parts must remain at least **150 mm horizontally from the bulb center**, with the device able to sit centered below the lamp. | Keep the device inside its allowed footprint; verify actual placement and access. |
| Water | **100 mL**, from a source bath expected to be near room temperature. | Optimize heat delivered to the water, not merely reflector or support temperature. |
| Cup dimensions | Clear plastic 9 oz party cup; approximately **99.1-101.6 mm tall**, with **73.7-76.2 mm mouth diameter** (3.9-4.0 in and 2.9-3.0 in respectively). | Dimensions are approximate, not a guaranteed cup profile. Measure representative cup bases and tapers. |
| Heating time | Regionals: **10 min**. States/Nationals: **10-15 min**, in **1 min increments**. | Calibrate both heat gain and temperature prediction over the applicable durations. |
| Temperature measurement | Supervisor measures starting and final water temperatures to **0.1 degrees C**, using the same thermometer for a given team. | Competition performance must be evaluated using water temperature after cup removal. |

Sources: rules 4.a-g and 5, Part II.a, c, g.

### 1.3 Setup, handling, and scoring constraints

- Impound the device and spare parts at room temperature. The rules permit one preconstructed device, spare parts, setup tools, and prepared calculation graphs/tables; only the device and spare parts require impound (2.d).
- Complete device assembly, alignment, and adjustments during the **3-minute Device Setup Time**. After that, only cup insertion/removal is allowed (5, Part II.b).
- Insert the supplied cup during the following **up-to-1-minute Water Setup Time**. Do not alter or otherwise manipulate the cup or its water (5, Part II.d).
- Do not touch the device or lamp setup during heating. Submit the final temperature prediction in degrees Celsius before heating ends (5, Part II.e-f).
- After lamp shutoff, remove the cup completely from every device component and place it on the Testing Surface beside the device. Aim to finish removal and supervisor measurement within **1 minute** (5, Part II.g).
- Device performance contributes up to **30 points for temperature gain** and **20 points for prediction**; the exam contributes up to 50 points. Temperature gain is final minus starting water temperature, floored at zero for scoring (6.c-f).
- Each remaining construction violation multiplies temperature and prediction scores by **0.7**; each competition violation multiplies them by **0.9**. Prohibited energy sources or touching the device/lamp during heating zero both device scores; hazardous/unsafe devices may not be tested (3.b, 3.f; 5, Part II.e; 6.g-i).

### 1.4 Reference lamp fixture: user-supplied specification

The supplied "Clamp Lamp with Reflector" product image, product number **0151**, is the initial reference for a typical practice fixture. These are **product-image dimensions, not event-mandated dimensions**; the tournament fixture may differ.

| Image specification | Metric equivalent | Interpretation |
| --- | --- | --- |
| Reflector mouth diameter: 8.5 in | 215.9 mm | Nominal external mouth diameter; measure the usable opening separately. |
| Dimension labeled 4.25 in | 107.95 mm | Appears to indicate reflector depth; verify endpoints on the actual fixture before using it in a clearance model. |
| Dimension labeled 10 in | 254 mm | Shown across the clamp/fixture assembly; not the bulb height above the Testing Surface or an optical focal length. |
| Product marking | UL Listed | Shown in the image; does not establish a particular bulb compatibility or wattage rating. |

Before powered practice, verify the actual fixture/socket rating and manufacturer approval for the selected 100-125 W heat bulb. The image does not specify the bulb, bulb protrusion, emitting-element position, beam angle, or irradiance distribution.

**Collector implications:** The older 280 mm bowl envelope is 64.1 mm wider than this lamp's nominal reflector mouth, or 32.05 mm farther out on each side when centered. This does not establish whether the collector's outer area is illuminated: beam size and intensity depend on the bulb, lamp reflector, and separation. Map the illuminated footprint at the collector rim and water-region heights at representative legal bulb heights before changing the collector aperture.

Measure the installed bulb-bottom position, lamp-rim position, and lowest surrounding hardware separately. Continue using the **bulb bottom**, not the lamp reflector rim or its 4.25-inch dimension, as the rules' height reference. The lamp reflector also redirects light, so the complete incident field cannot be modeled as rays from a single bare-bulb point focus.

## 2. Design objective and current direction

Maximize repeatable water temperature gain while preserving accurate final-temperature prediction, safe cup handling, and rule compliance.

Use a passive, upward-opening reflector around a removable, unmodified cup, with a flat circular cup floor. The revised prototype uses a **finite-source ellipsoidal reflecting surface**, ABS construction, the existing Mylar/bedding allowance, and a flat rim supporting clear food wrap **across the aperture only**. The historical `ThermoDynamicsParabolicMirrorCollector` filenames are retained. Section 12 defines the current geometry and the limitations of modeling the bulb plus metal lamp reflector.

The existing Cup and Bowl designs remain unchanged as comparison baselines. **A parabola focuses parallel axial rays, not all rays from a nearby lamp.** An ideal ellipsoid instead redirects rays between two point foci; neither idealization completely describes an extended bulb inside a lamp reflector or transmission through a plastic cup. The revised shape is a direct-bulb correction checked against illustrative bulb-plus-reflector scenarios, not an exact reconstruction of the fixture.

**Reported benchmark:** The user reports that the existing `Cup` device reaches **77 degrees C** with a **110 W bulb at 400 mm bulb height**. This is a reported observation, not an independently reproduced result. Initial water temperature, heating duration, actual cup geometry, device elevation, ambient conditions, and measurement delay were not supplied. The new design's goal is to exceed that result under matched conditions; no calculated or measured improvement is claimed yet.

## 3. Initial construction parameters

**Units:** millimeters unless stated otherwise. Values below describe the current CAD baseline or proposed work, not additional event rules. Measure the finished, lined assembly with the actual cup installed.

### 3.1 Existing bowl CAD baseline (not the new prototype)

For this freestanding baseline, set `z = 0` at the Testing Surface/device bottom. Do not add a stand or box without recomputing all absolute heights.

| Parameter | Current value | Notes |
| --- | --- | --- |
| Event envelope | 300 x 300 x 300 maximum | Applies to the complete testing assembly, not just the printed shell. |
| Nominal reflector envelope diameter | 280 | Leaves 20 total width allowance inside the event limit, or 10 per side if centered. |
| Overall reflector height | 280 | Leaves 20 height allowance; do not assume that allowance can accommodate an arbitrary attachment. |
| Clear optical aperture diameter | 273 | Calculated as `280 - 2 * 3.5`; lining can reduce this. |
| Reflector wall thickness | 3.5 | CAD thickness, not a verified thermal-safety rating. |
| Bottom/base plate thickness | 3 | Included in the overall height. |
| Stability base diameter | 260 | Check tipping resistance with 100 mL water loaded. |
| Stability ring width | 15 | Current radial ring width. |
| Stability spokes | 6, each 16 wide | Current structural geometry. |
| Assumed maximum cup base diameter | 60 | CAD assumption only; the rulebook does not specify the base diameter. |
| Cup platform/pedestal diameter | 72 | Nominal 6 radial support margin for a 60 diameter base. |
| Cup platform thickness parameter | 4 | The model uses a full supporting pedestal rather than a free-standing thin disk. |
| Cup-support top height | 63.33 | `280 / 3 - 30`, measured above the Testing Surface. |
| Nominal optical target height | 93.33 | `280 / 3`, measured above the Testing Surface. |
| Target above cup base | 30 | Must be checked against the actual 100 mL water depth; not a specified water level. |
| Nominal source-focus height | 475 | Midpoint of the 400-550 States range; not the midpoint of the full Nationals range. |
| Nominal source-focus distance above rim | 195 | `475 - 280`; actual emitter location requires calibration. |
| Profile sampling / rotational facets | 0.75 / 180 | Existing `profile_step` and `$fn`; verify lining smoothness separately. |

With the specified approximate cup height and no extra riser, the cup top is about **162.4-164.9 mm above the Testing Surface**, below the 280 mm rim. Check that the deep bowl still permits fast, spill-free cup insertion and complete removal.

At the minimum legal bulb-bottom height, the nominal vertical bulb-bottom-to-rim separation is **120 mm** (`400 - 280`). This geometric gap is **not a safety certification**; inspect clearance to the entire lamp assembly and follow the fixture/bulb manufacturer's requirements.

### 3.2 Earlier material options

The following table records the initial options. The selected materials and dimensional allowances for the new prototype are specified in section 6.5.

| Component | Initial design choice | Acceptance condition |
| --- | --- | --- |
| Reflecting surface | Smooth household aluminum foil or another nonhazardous, heat-suitable reflective sheet on the inward-facing shell. | Secure edges; minimize wrinkles; no delamination or exposed sharp edges. Compare useful water heating, not visible brightness. |
| Printed structure | Existing printed reflector shape as a prototype former/support. | Select material using documented temperature limits; prove it will not soften, distort, smoke, or damage the cup under worst-case practice conditions. |
| Cup support | Stable, nonlocking support for several representative cup profiles. | No cup modification, squeezing, spill risk, or device component leaving with the cup. |
| Insulation | Consider nonhazardous, non-vacuum insulation outside useful optical paths. | No prohibited commercial cooler/thermos or hazardous fibers; keep every part within the envelope. |
| Absorber | Evaluate a removable, passive dry-side absorber around the cup exterior. | No paint, tape, or other modification applied to the supplied cup; no water contact; stays with the device on removal; no cup overheating. |
| Cover | Not included in the initial baseline; evaluate only if it improves net water gain. | No water contact or cup alteration; preserve access and assembly limits; do not obstruct useful incident radiation. |
| Alignment/adjustment | Use passive guides and pretested settings; lock the configuration during Device Setup Time. | No adjustments after Device Setup Time other than inserting/removing the cup. |

Do not deliberately produce a small, intense hot spot on plastic. Favor distributed heating over the water-containing region and reject any configuration that locally deforms the cup, even if average water temperature remains low.

### 3.3 Existing variants and integration cautions

- `ThermoDynamicsHeatCollectionCup.scad` is a separate foam-box insert concept, not the freestanding baseline. Its 127 mm square socket, 152.4 mm lip, 70 mm cup opening, 95 mm assumed cup height, and 85 mm above-box reflector height are design-specific values, **not rule limits**. Its modeled insert height is 108 mm, excluding the external box; verify the entire box-plus-insert assembly against the 300 mm cube.
- The compact insert assumes a source focus 170 mm above its rim. Recalculate the absolute source height from the Testing Surface, including the box geometry, before comparing it with legal lamp heights. Its 95 mm cup-height assumption is shorter than the rulebook's approximate cup height.
- A 70 mm opening is smaller than the stated cup mouth diameter. It can accept a tapered cup only if the mouth remains above the opening and the actual cup profile clears the support; confirm fit and removal physically.
- `ThermoDynamicsCupRiser15mm.scad` currently sets `riser_height = 30`, despite its filename. Treat source parameters and measured parts as authoritative. Any riser changes the cup/water position relative to the optical target and requires renewed alignment and envelope checks.

## 4. Heat-collection design basis

For approximately 100 g of water:

```text
Water heat capacity = m * cp
                    ~= 100 g * 4.18 J/(g * degrees C)
                    ~= 418 J/degrees C

Water energy gain   ~= 418 * (T_final - T_start) J
Average net heating ~= 418 * (T_final - T_start) / heating_seconds W
```

For example, a 1 degree C rise in 10 minutes corresponds to about **0.70 W of average net energy accumulation in the water**. This excludes energy stored in the cup/device and does not imply the lamp-to-water transfer is constant.

The useful design balance is absorbed lamp energy minus losses to air, evaporation, the support, and the surroundings. More reflector area helps only if that area is illuminated and redirects energy usefully. More insulation helps only if it does not block more heating than it saves. Added structure or absorbers can consume a significant share of a short heating interval warming themselves.

Treat source height, cup geometry, reflector finish, alignment, thermal mass, and removal delay as measured calibration inputs. Do not infer the final temperature from ideal ray geometry or bulb wattage alone.

## 5. Initial verification and optimization plan

1. **Compliance and fit:** Measure the fully assembled device with the cup installed. Check the 300 mm cube, representative cup profiles, dry separation from the water, allowed materials, and inspection/disassembly access.
2. **Handling:** Rehearse the 3-minute device setup, 1-minute cup insertion, and complete post-heating cup removal/measurement. Test handling under an unpowered lamp in its actual position.
3. **Thermal safety:** With adult supervision and manufacturer-compliant lamp mounting, test the closest source height, highest allowed bulb wattage, and longest applicable heating duration. Reject softening, smoke, loose foil, cup damage, or hazardous reflected radiation. Never leave powered testing unattended.
4. **Controlled comparison:** Compare a bare cup, a simple reflector, and the ellipsoidal baseline using 100 mL in matching cups. Hold initial water/room temperatures, lamp, alignment, heating time, and final-measurement delay as consistent as possible.
5. **Optimization:** Change one factor at a time: lining finish, aperture, cup elevation, target position, dry-side absorber, or insulation. Use at least three repeats for promising settings and alternate trial order to reduce lamp/room drift.
6. **Height/time calibration:** Cover all applicable tournament heights and heating times. Use measured temperatures to select settings and prepare prediction tables; do not assume the nominal 475 mm focus works equally well across the full range.
7. **Competition-like confirmation:** Remove all practice-only sensors from the device and confirm final performance using only starting and post-removal water measurements.

For each trial, record configuration, cup dimensions, 100 mL fill, bulb model/wattage, bulb-bottom height, room temperature, starting water temperature, heating duration, final water temperature, removal/measurement delay, temperature gain, and prediction error.

## 6. Earlier parabolic 2 mil Mylar prototype (superseded dimensions)

### 6.1 Cup fill level and target height

A 9 oz capacity does not uniquely determine the depth of a 100 mL fill. The rulebook supplies approximate external height and mouth diameter, but not the internal base diameter, taper, or bottom thickness. The following **provisional internal frustum** is used to make the CAD reproducible:

| Cup parameter | Assumed value |
| --- | --- |
| Internal bottom diameter | 50 mm |
| Internal top diameter | 74 mm |
| Internal usable height | 100 mm |
| Internal bottom above exterior cup support | 1 mm |
| Exterior height allowance | 101.6 mm |
| Maximum exterior base diameter | 60 mm |
| Water volume | 100,000 mm3 = 100 mL |

Let `h` be water depth above the internal cup bottom, `rb = 25 mm`, and `k = (37 - 25) / 100 = 0.12`. The cup radius at height `h` is `r(h) = rb + k*h`.

```text
V(h) = PI * h / 3 * [rb^2 + rb*r(h) + r(h)^2]
     = PI * [rb^2*h + rb*k*h^2 + k^2*h^3/3]

Solve V(h) = 100000 mm3:
water depth h                  = 41.9261 mm
water-surface diameter         = 60.0623 mm
mid-depth above internal floor = 20.9631 mm
target above exterior support  = 1 + h/2 = 21.9631 mm
```

With the prototype's support at `z = 4 mm`, the water surface is **46.9261 mm above the printed device bottom**, and the nominal target is **25.9631 mm above that bottom**. Half the depth is the requested geometric target; it is not the frustum water volume's centroid, nor a guarantee that optical concentration there maximizes heating.

Sensitivity matters: holding the assumed 74 mm internal mouth and 100 mm interior height constant, bottom diameters of 45, 50, 55, and 60 mm give respective water depths of approximately **47.12, 41.93, 37.13, and 32.79 mm**. Measure the actual cup or directly measure the 100 mL fill depth before committing to a final print. The SCAD calculates fill depth from the editable internal dimensions.

### 6.2 Flat-bottom paraboloid construction

Use a **78 mm diameter unlined flat ABS floor**, supporting an assumed exterior cup base up to 60 mm across with 9 mm radial margin. Keep film seams, uneven tape overlaps, and adhesive ridges off this standing surface.

Coordinates refer to the **intended installed reflecting surface**, with `r` measured from the central axis, `z0 = 4 mm` at the flat floor, and `r0 = 39 mm` at its edge:

```text
F = target above the flat support = 21.9631 mm
f = [F + sqrt(F^2 + r0^2)] / 2   = 33.3611 mm

z(r) = z0 + (r^2 - r0^2) / (4*f), for r >= r0
virtual vertex = z0 - r0^2/(4*f) = -7.3980 mm
geometric focus = virtual vertex + f = 25.9631 mm
```

The virtual vertex is below the flat support and is not printed. Simply setting the parabola's focal length to half the water depth would put the focus in the wrong place once the center is replaced with a flat cup floor.

**Height revision:** Widening the former 70 mm floor to 78 mm makes the bowl shallower while retaining the **250 mm aperture** and the same nominal water-midpoint focus. Inside depth is now **105.692 mm**, compared with **105 mm for the old Cup** and **113.774 mm for the superseded glass design**. The reflecting rim is at **109.692 mm above the new print bottom**, versus the Cup's 108 mm rim. This meets the requested approximately equal/slightly higher bowl height without shrinking the outer collecting opening. The wider unlined center reduces projected reflecting annulus area by about **2.06%**; it is a height/handling trade-off, not proof of greater absorbed energy.

### 6.3 Mirror thickness compensation and selected dimensions

The selected **2 mil = 0.002 in = 0.0508 mm** reflective Mylar replaces the former 1.016 mm glass. A further **0.20 mm normal allowance** remains provisionally reserved for adhesive/bedding, for a **0.2508 mm total lining stack**. Measure the installed stack; an unverified adhesive layer now dominates film thickness. The SCAD offsets the ABS mounting surface **outward and downward along the surface normal** from the intended reflecting surface, rather than allowing the lining to shift the nominal focus.

```text
m = r / (2*f)
outward/downward unit normal = [m, -1] / sqrt(1 + m^2)

ABS mounting surface = reflecting point + 0.2508 mm * normal
ABS outer surface    = reflecting point + (0.2508 + 2.4) mm * normal
```

This is not a uniform horizontal radius increase. Sloping walls require a normal offset. Use **smooth, specular metallized film**, not clear PET or embossed/diffusing grow-room film. Orient the reflective coating toward the cavity where the product permits; the model assumes the reflecting face is at the exposed side of the stack. A coating behind PET needs its own optical/refraction treatment.

A paraboloid is doubly curved: an unstretched flat sheet cannot lie on it perfectly without cuts or wrinkles. Fit narrow meridional gores/petals, starting with a cold trial of 24-48 strips and adjusting their width to eliminate creases. Minimize overlaps, keep seams flat, and do not assume one stretched sheet is an exact parabola. The nominal curve is sampled every **0.25 mm radially** with **360 circumferential facets**, finer than the former 0.5 mm / 240-facet mesh. This reduces CAD faceting; print texture, adhesive lumps, wrinkles, coating quality, and actual incident-ray directions can dominate.

For the same revised analytical curve, a specular check of sampled triangular-face rays reduces the largest sampled **closest-approach error to the nominal focus from 1.62 mm to 1.08 mm** with the finer mesh. Exact analytical parallel rays meet the mathematical focus to numerical precision. This is not a measured focal spot, an exhaustive optical bound, or a prediction for the real lamp.

| New prototype parameter | Selected/calculated value |
| --- | --- |
| Finished clear aperture | **250 mm** |
| Flat cup floor | **78 mm diameter**, top **4 mm** above print bottom |
| ABS shell normal thickness | **2.4 mm**, approximately six nominal 0.4 mm extrusion widths |
| Reflective Mylar thickness allowance | **0.0508 mm / 2 mil** |
| Additional adhesive allowance | **0.20 mm**, provisional |
| Shell outside diameter, excluding wrap flange | **254.677 mm** |
| Circular outside diameter, including wrap flange | **262.677 mm** bare; **263.179 mm** with the assumed outer Mylar/bedding |
| Overall printed width/depth with box seating lid | **279.4 x 279.4 mm**; see section 11 |
| Printed height / flat wrap-support plane | **111.692 mm** |
| Finished cover plane with Mylar and bedding over the rim | **111.943 mm**, using the same 0.2508 mm lining allowance |
| Installed reflecting rim height / inside bowl depth | **109.692 mm / 105.692 mm** |
| Wrap flange clear opening / flat radial bonding width | **250 mm / 6.339 mm** |
| Smooth outside rim / lining-wrap height | **15 mm vertically below the printed rim top** |
| Outside rim collar radial wall thickness | **2.4 mm** |
| Rubber-band groove / retaining lip | **None**; smooth cylindrical outside surface |
| Finished cover plane above reflecting rim | **2.2508 mm**; bare printed support is 2 mm above it |
| Finished cover plane above assumed cup top | **6.343 mm** |
| Minimum modeled bare-support-to-cup clearance | **5 mm**, checked by a CAD assertion; reduced from 10 mm for the shallower bowl |
| Cup top with assumed 101.6 mm exterior height | **105.6 mm** above device bottom |
| Nominal focus above device bottom | **25.963 mm** |
| Design assembly target | At most **285 mm**, not 285 cm, per dimension; 15 mm below the 300 mm rule limit |
| Extra finish reserve | **2 mm per outside face**; 279.4 mm square hardware plus reserve is **283.4 mm** |
| Curved lining area | Approximately **748 cm2**, excluding seams and waste |
| Curved Mylar-only mass estimate | Approximately **5.28 g**, assuming 1.39 g/cm3 PET density; excludes coating, adhesive, rim lining, and overlaps |

The standing floor is unlined. Its narrow perimeter transition joins the backing below the intended reflecting-surface edge. The wrap flange is a continuous flat annulus outside the 250 mm clear opening; it does not put a printed lid over the aperture. The STL contains ABS only; Mylar, adhesive, clear cover film, water, and focus markers are not printable geometry.

The box integration in section 11 supersedes the earlier thin-wall-box concept: an **11-inch outside-width XPS box** with **1-inch or 1.5-inch walls** supports an integrated square lid lower on the bowl. Its wide upper rim remains above the foam box. The printed part includes the lid/locating skirt, not the foam box or loose insulation. Elevating the collector changes its distance to the lamp and requires fresh calibration.

### 6.4 Why 250 mm is the starting size, not a proven optimum

For the same flat floor and nominal focus, aperture changes both curved area and depth:

| Finished aperture | Mirror rim above print bottom | Curved lining area | Approximate cavity volume below rim | Mylar-only mass estimate |
| --- | --- | --- | --- | --- |
| 220 mm | 83.3 mm | 524 cm2 | 1.70 L | 3.70 g |
| **250 mm** | **109.7 mm** | **748 cm2** | **2.85 L** | **5.28 g** |
| 280 mm | 139.5 mm | 1,026 cm2 | 4.49 L | 7.24 g |

Areas assume a smooth paraboloid; Mylar masses assume 0.0508 mm PET at an illustrative 1.39 g/cm3 and exclude adhesive, coating, rim lining, and overlaps. Cavity volumes are geometric air-space volumes before subtracting the cup, not additional water volumes. The 220 mm version is too shallow for this cup; the 280 mm example exceeds the new 285 mm footprint target once its rim and finish reserve are included. These are comparison calculations, not additional printable variants.

**Only the cup contains 100 mL of water.** A larger reflector primarily adds air and solid material, not more water. Current estimated air has about **3.37 J/K** reference heat capacity, whereas 100 g water has about **418 J/K**. Replacing the earlier approximately 199 g curved glass lining with approximately **5.28 g Mylar** substantially reduces lining mass. At an illustrative PET specific heat of 1.0-1.2 J/(g*K), the curved film contributes only about **5-6 J/K**, excluding adhesive and rim lining, versus the former glass estimate of about 167 J/K. Actual material properties and participating temperatures are unverified. The ABS shell/lid still has substantial thermal mass; convection and evaporation remain separate losses.

The 250 mm aperture is 34.1 mm larger than the 215.9 mm lamp-reflector mouth, leaving **17.05 mm extra radius**. This is a practical first-test allowance, not a calculated beam cutoff. Moving to 280 mm adds about **37% curved lining area** while increasing the available annular projected collecting area by about **28%**, but fails the present rim/footprint budget. The 250 mm aperture is preserved independently of box-wall thickness; the CAD never automatically shrinks the reflector to fit a smaller skirt.

The aperture-only wrap adds a geometric lower bound: with this floor, cup height, and focus, approximately **248.83 mm clear aperture** is needed to put the bare support 5 mm above the cup. Thus **250 mm is the smallest of these round-number candidates meeting the selected cover-clearance target**. A 240 mm aperture would fail. The reduced clearance is intentional to meet the requested shallower height; verify film sag and passive cup access rather than assuming the earlier 10 mm gap remains.

Define a measurable "wide enough" criterion: select the smallest aperture that achieves at least **95% of the largest safe candidate's matched-condition temperature gain**, with repeatability taken into account. Use matched interchangeable annular masks fixed before setup ends as an initial optical screen, then compare actual smaller designs because masks do not remove structural thermal mass. Measure the lamp's footprint at each candidate rim height; different aperture sizes have different rim heights.

**Finite-source limitation:** The parabola focuses **parallel axial rays** at the requested water midpoint; thinner film and a finer mesh do not change that incident-ray assumption. For illustration, ideal specular reflection with a bare on-axis point source at `z = 400 mm above the print bottom` gives an outer-rim axis crossing around **86.5 mm**, not the nominal 26.0 mm target. This ignores the lamp reflector, cup refraction, coating/substrate effects, and obstructions. It is not a performance prediction, and a competition bulb 400 mm above the Testing Surface is at a different height relative to an elevated collector. Actual lamp rays can be mixed, divergent, or approximately collimated. Changing to an arbitrarily guessed finite-source curve cannot honestly guarantee maximum heat delivery. Measure the installed emitter/beam and compare against the existing ellipsoidal approach before selecting a lamp-specific replacement.

**What is optimized here:** the true-parabola constraint, nominal water-midpoint focus, requested near-Cup depth, thin lining compensation, and reduced mesh faceting, while preserving the 250 mm opening. A smooth, accurately fitted film avoids the former 5 mm glass facets and has much less lining mass. **What is not established:** the real lamp's best curve, spectral reflectance/absorption, useful power entering the water, or a global temperature maximum. A visibly shiny Mylar product is not automatically a high-quality specular heat reflector.

### 6.5 Selected materials and limitations

| Material | User-supplied specification / purpose | Design treatment |
| --- | --- | --- |
| ABS filament | Print the collector shell and flat floor. | 2.4 mm nominal shell and 4 mm floor; use filament-specific printer settings and manufacturer temperature data. Nominal extrusion widths do not guarantee finished thickness or strength. |
| Metallized Mylar reflecting film | User-selected **2 mil / 0.0508 mm**; exact product/coating not supplied. | Replaces the glass tiles. Reserve film plus 0.20 mm provisional adhesive; fit wrinkle-free gores and verify specularity, reflecting-side orientation, service rating, and adhesion. Clear uncoated Mylar is not a mirror. |
| BOMEI PACK aluminum foil tape | Screenshot selection/title: **6 in x 30 yd** (152.4 mm x 27.432 m). Image also shows a 3-inch roll; verify the delivered width. Label: **3.15 mil** thickness, approximately **0.080 mm**, with layer basis unconfirmed. | Use outside the ABS as a proposed reflective/sealing skin. The thickness label is not a verified adhesive-inclusive assembly thickness or temperature rating. |
| Clear plastic food wrap | User-requested aperture cover; brand, polymer, thickness, and service-temperature limits not supplied. | Span the top opening only, supported by the flat rim. Do not wrap the whole device, touch the water, or assume visible clarity means infrared transparency. See section 6.7 for cup access and safety conditions. |
| Bulk insulation, later | Not selected. | Foil tape alone is not substantial bulk insulation. Use only nonhazardous, heat-compatible material; no fiberglass, mineral wool, asbestos, prohibited commercial cooler/thermos, or vacuum device. Keep it outside useful light paths. |
| Additional mirror adhesive, if needed | 3M 468MP transfer adhesive is the preferred candidate for trials on smooth ABS/mirror backing; compatibility and installed performance remain unverified. CAD retains the 0.20 mm provisional bedding allowance. | Compare with 3M VHB 5925 foam tape as described in section 10. Prepare and press the surfaces, allow bond-strength buildup before heating, and verify measured service temperatures. Recalculate the offset from the installed stack before changing CAD. |

Earlier purchase link: [Amazon ASIN B0C6Q4Q8V2](https://www.amazon.com/dp/B0C6Q4Q8V2). The page could not be retrieved for independent product matching; the earlier screenshots described the superseded glass tiles and foil tape, not a verified Mylar product.

**Thermal safety:** A reported 77 degrees C bulk water temperature does not establish safe cup, ABS, or adhesive temperatures. Local illuminated surfaces can be much hotter. The supplied party cup's polymer and safe-use temperature are unknown. Verify supplier compatibility and supervise short, progressively longer practice trials; stop for softening, distortion, odor, loosening, or adhesive failure. Do not deliberately concentrate radiation on exposed plastic or look into reflected lamp light. Do not add a team sensor to the competition device; practice-only surface-temperature measurements must be removed before impound/testing.

**Water stratification reported by the user:** The upper water may reach about **85 degrees C** while the bottom remains around **60-70 degrees C**. These are supplied approximate values, not independently verified measurements. If confirmed, they reduce the expected cup-bottom thermal exposure relative to assuming uniform 85-degree-C water, but do not establish the temperature of the cup underside, ABS, mirror backing, or insulation hot face. Lamp-facing surfaces may still be hotter than either water region. A bottom-water temperature of 70 degrees C would leave only about 4 degrees C to FOAMULAR NGX's published approximately 74-degree-C maximum service temperature; this is not sufficient evidence to approve the proposed hot-side foam placement.

An 85-degree-C surface reading is **not equivalent to 85-degree-C average water temperature or a guaranteed supervisor-recorded final temperature**. Compare designs using the same measurement location, instrument, removal delay, and permitted handling. Do not stir or otherwise manipulate the competition cup/water beyond what the rules permit. Reproduce the supervisor's measurement procedure in practice.

### 6.6 CAD deliverables and acceptance

- **Editable source:** `ThermoDynamicsParabolicMirrorCollector.scad`.
- **Printable shell with box lid:** `ThermoDynamicsParabolicMirrorCollector.stl` defaults to 1-inch foam walls; `ThermoDynamicsParabolicMirrorCollector-Box1p5in.stl` is the separate 1.5-inch-wall version. Both use an 11-inch outside box width.
- OpenSCAD preview shows ghosted continuous lining, water, and nominal focus; these references are excluded from STL export. The lining preview does not simulate wrinkles or seams.
- Change cup parameters and re-export if measured internal dimensions differ. Set `reflective_film_thickness` and `additional_adhesive_thickness` from the installed Mylar stack. Do not scale the STL globally: scaling also changes cup fit, focus, and thickness allowances.
- Print upright with the flat base on the bed. The near-floor wall rises at about **30 degrees above horizontal**, steepening toward the rim, and the wrap flange adds an outward overhang; obtain slicer-specific support/overhang guidance for ABS. Supports and brim, if used, are manufacturing aids to remove, not extra competition geometry. Avoid sanding away the calculated mirror backing offset.
- Verify finished dimensions after ABS shrinkage, flat-floor stability with the actual cup, secure heat-compatible film, dry water isolation, and timed cup removal before powered comparisons.
- The current print bounds are **279.4 x 279.4 x 111.692 mm**. The circular bare rim is only 262.677 mm across; the square lid, not the parabola, determines the footprint.
- Parameter checks cover both exported wall variants and thinner 12.7/6.35 mm walls. Oversized width/height, an oversized 280 mm aperture with its rim, and invalid lining thickness are rejected; the reflector is never automatically rescaled.

### 6.7 Aperture-only plastic-wrap cover

The **clear cover film** spans the **250 mm opening**; it is separate from the reflective Mylar lining. The printed annular support is at **z = 111.692 mm** and is **6.339 mm wide**. Allowing 0.0508 mm Mylar plus 0.20 mm bedding over the rim places the nominal finished cover plane at **z = 111.943 mm**. Drape the cover perimeter down over the outside edge, rather than wrapping the entire body. Its purpose is to reduce bulk air exchange and associated convection/evaporation losses; it does not eliminate heat loss.

The outside rim remains a **smooth 15 mm-tall vertical collar**, with **no rubber-band groove or retaining lip**. This is its vertical height, not its radial wall thickness or top-landing width. The full top landing and smooth outer surface remain available for Mylar wrap. The collar has a **2.4 mm radial wall thickness** and ends at **z = 96.692 mm**.

In the default 1-inch-wall version, the collar bottom clears the square printed lid's upper surface by approximately **11.535 mm**. Both exported wall-thickness variants include this collar. The Mylar/bedding over the rim adds **0.2508 mm** above the print. A rubber band is **not mechanically captured** on the smooth rim; secure cover retention must be checked separately rather than relying on the removed groove.

Fit separate Mylar strips over the top and outside rim if needed; do not pull the bowl lining taut across a corner and distort its reflecting surface. Keep reflective film out of the clear opening and off the cup's standing floor. Secure all strip edges with a verified heat-compatible attachment, not merely pressure from the cover band. The preview's continuous lining is a placement reference, not a wrinkle/seam simulation.

| Optional low-stretch band starting fit, without a groove | Specification |
| --- | --- |
| Suggested material | Thin, unreinforced silicone band with a service rating suitable for measured rim temperature; verify actual composition |
| Suggested band width | Approximately **3 mm / 1/8 inch**; no dedicated band seat is provided |
| Starting relaxed laid-flat length | Approximately **381 mm / 15 inches** |
| Corresponding relaxed loop circumference | Approximately **762 mm / 30 inches** |
| Bare smooth-rim circumference | Approximately **825 mm / 32.49 inches**, before lining/cover/band-thickness allowance |
| Nominal extension around bare rim | Approximately **8.3%**; installed lining increases this, and actual force depends on band material and cross-section |

These are starting fit dimensions, not a tested holding-force or temperature certification. Do not confuse laid-flat length with loop diameter or circumference. Test on a cool, empty device first, using the least tension that securely holds the cover. Remove print burrs or support residue, protect film edges, and verify that the cover and band do not tear or slip off the smooth rim. Do not carry the device by the band or film.

Keep the cover taut but unstressed and allow for thermal slackening. Nominal clearances are now only **6.343 mm above the assumed cup rim** and **65.017 mm above the initial water surface**. Use **2 mm maximum downward sag** as an initial assembly acceptance target, rechecked hot; this tighter target replaces the former 5 mm sag allowance and is not a film rating. Reject contact/snags during passive cup insertion/removal. Nothing, including softened film, may touch the water. Keep all film/tape edges inside the **285 mm assembled target**, using the 2 mm-per-face finish budget. Fit the band without dragging or peeling the Mylar strips.

**Cup-access constraint:** Install the cover and band on the empty device during Device Setup Time, before the water cup is inserted. This avoids stretching a band around a filled cup and disturbing the water. The rules put Device Setup Time before water/cup insertion and prohibit later modifications other than cup insertion/removal. A permanently sealed, unbroken film sheet would prevent the required sequence. Do not plan to peel the cover off, re-tape it, or add/resecure the band after inserting the competition cup.

A provisional access arrangement is **two perpendicular 90 mm center slits** with a second preinstalled, loosely overlapping split-film layer, so the cup itself can displace the flaps during insertion and removal. All cuts and attachments must be completed during Device Setup Time; do not manually rearrange flaps during heating. This is **not an airtight seal**, and no 90 mm slit dimension is guaranteed to fit every cup. Rehearse insertion/removal with the actual cup and verify the opening does not tear, snag, lift the device, or leave film attached to the cup.

**Obtain an official clarification before relying on this passive flap arrangement**: the supplied rules do not explicitly resolve whether moving cover flaps solely through cup insertion/removal is acceptable, or how condensate returning from a device cover is treated under the water-isolation/no-additions rules. If the arrangement is not accepted, use the device without film or an explicitly approved access configuration; do not assume sealing overrides the handling rules. Avoid deliberately sealing a pressurized enclosure.

Food wrap can absorb/reflect part of the lamp's spectrum despite appearing clear, and it may soften, sag, or lose adhesion under the lamp. Verify the actual manufacturer's permitted use and temperature limits before powered tests; do not infer heat-lamp suitability from microwave/food-use labeling. Condensation can further change transmission and droplet behavior.

Compare **no film versus film** on the same collector with matching water, lamp height, heating time, initial temperatures, and removal delay. Retain the cover only if the reduction in losses exceeds the reduction in useful incoming radiation and the full handling/safety checks pass. Record film brand, polymer if known, layer count, tension, access geometry, condensation, and sag as calibration inputs.

**Design status:** A buildable parametric first prototype and STL are provided. The 250 mm aperture and assumed cup profile are provisional; neither a global optimum nor a result above 77 degrees C can be established without matched physical tests. Preserve the existing `Cup` device as the benchmark and record starting temperature, duration, and all setup heights before drawing performance conclusions.

## 7. Comparison with HeatCollectionCup and temperature targets

### 7.1 Calculated changes versus demonstrated improvements

The comparison uses the current `ThermoDynamicsHeatCollectionCup.scad` and `ThermoDynamicsParabolicMirrorCollector.scad`. The old values describe its unlined CAD surface; the new optical values describe the intended installed mirror-front envelope. Added lining on the old Cup would change its actual cavity and optics.

| Parameter | Existing HeatCollectionCup | New prototype | Interpretation |
| --- | --- | --- | --- |
| Optical profile | Ellipsoid | Paraboloid | A change of optical assumption, not a proven improvement. |
| Clear upper aperture | 195.0 mm diameter | 250.0 mm diameter | About 28% larger diameter and 64% larger projected opening area. |
| Projected opening area | About 299 cm2 | About 491 cm2 | Useful absorbed power does not automatically increase by the same percentage. |
| Cup-support-to-optical-rim depth | 105.0 mm | 105.692 mm | Only 0.692 mm deeper. The lined cover is 107.943 mm above the new cup support. |
| Lower curved-wall tangent angle | 30.4 degrees above horizontal | 30.3 degrees above horizontal | Similar near the floor. |
| Upper-rim tangent angle | 78.7 degrees above horizontal | 61.9 degrees above horizontal | New upper wall is less vertical. Neither profile has one constant wall angle. |
| Nominal focus above cup support | 30.0 mm | 21.96 mm | New target is about 8.0 mm lower, based on the provisional 100 mL cup calculation. |
| Incident-ray assumption | Point source 170 mm above rim | Parallel axial rays | The nearby lamp can favor the ellipsoid; verify actual installed source location. |
| Flat cup support | Closed floor beneath a 70 mm cup well | Explicit 78 mm flat standing disk | Wider center permits the shallower parabola without changing its nominal focus or outer aperture. |
| Mirror thickness | No dedicated lining allowance | 0.0508 mm Mylar plus 0.20 mm provisional bedding | Normal-offset backing preserves the intended reflecting envelope. |
| Aperture-cover attachment | No dedicated flat wrap flange | 6.339 mm radial flat wrap flange | Supports an aperture-only clear-film cover, subject to section 6.7. |
| Empty cavity to optical rim | About 1.97 L | About 2.85 L | About 45% larger; excludes the cup. |
| Empty cavity to lined cover plane | No dedicated cover plane | About 2.957 L | Includes the 2 mm support gap and 0.2508 mm rim lining stack. |
| Illustrative air outside the cup | About 1.59 L to old rim | About 2.585 L to new cover | Excludes cup headspace; see section 7.3. Assumes the same exterior cup: 60 mm base, 76.2 mm mouth, 101.6 mm height, with a linear taper. |

The existing ellipse's source focus is 278 mm above the insert's own bottom. Matching a 400 mm bulb/source reference would place that bottom about 122 mm above the Testing Surface, ignoring the difference between bulb bottom and effective emitter. Measure the actual foam-box installation rather than assuming that the source is always at its design focus.

**Intended improvements:** more potentially illuminated aperture, a cup-depth-based nominal target, lightweight Mylar rather than glass, a near-Cup depth, and a dedicated cover rim. **Not demonstrated:** higher absorbed power, lower total heat loss, more accurate prediction, or a temperature above 77 degrees C. ABS thermal mass and finite-source focusing mismatch can still make the new prototype worse. A finite-source ellipsoidal revision is a candidate if measurements confirm that the parabolic assumption is unsuitable.

### 7.2 Development targets, not competition predictions

| Stage | Temperature/performance target | Required evidence |
| --- | --- | --- |
| Reference | Reported old Cup result: 77 degrees C at 400 mm / 110 W | Establish starting water/room temperatures, heating time, installed device elevation, cup, cover, and measurement delay. |
| First acceptance | Match or exceed the old Cup's temperature gain under matched conditions | At least three trials per design; compare repeatability as well as mean gain. |
| Initial improvement goal | **80 degrees C**, only if permitted by all material temperature limits | A conditional development goal, not an expected result or safe-use rating. |
| Stretch goal | **85 degrees C**, only if safe and supported by measured improvement | Do not pursue if the cup, film, ABS, adhesive, handling, or rules would be compromised. |
| Tournament prediction | The temperature calculated from the selected configuration's calibration and announced event conditions | Do not submit 80 or 85 merely because it was a development goal. |

Under the **illustrative, unconfirmed** conditions of a 25-degree-C start and 10-minute heating interval:

| Final temperature | Water temperature gain | Water energy accumulation | Average net power stored in water | Gain increase versus 77 |
| --- | --- | --- | --- | --- |
| 77 degrees C | 52 degrees C | 21,736 J | 36.2 W | Reference |
| 80 degrees C | 55 degrees C | 22,990 J | 38.3 W | 5.8% |
| 85 degrees C | 60 degrees C | 25,080 J | 41.8 W | 15.4% |

These are energy requirements, not modeled lamp-to-water efficiencies or measured prototype results. Compare temperature **gains**, not ratios of Celsius final temperatures. The allowed materials' temperatures, including local hot spots, take priority over any numeric target.

### 7.3 Air volume and the energy used to warm it

**Current shallower Mylar design:** The new collector contains approximately **0.992 L more air** than the Cup under the assumptions below. Heating one initial air charge from 25 to 85 degrees C requires approximately **71.7 J more**, equivalent to only **0.172 degrees C** of sensible heating in 100 mL water. Rim-top Mylar/bedding is already included. This does not predict the actual final-water-temperature difference. Repeated warm-air leakage, evaporation, and ABS/adhesive thermal mass can have larger effects.

#### Volume assumptions and boundaries

- Old Cup boundary: cavity from its cup-support floor to its optical rim. No extra cover gap is assumed because this CAD has no defined wrap flange.
- New boundary: the 78 mm-floor paraboloid up to the finished clear-cover plane, 2 mm support clearance plus 0.2508 mm Mylar/bedding above the reflecting rim.
- Both use the same illustrative exterior cup frustum: bottom diameter 60 mm, mouth diameter 76.2 mm, height 101.6 mm. Its outer displaced volume is approximately **0.37181 L**.
- The provisional internal cup frustum from section 6.1 has capacity **0.30568 L**; after adding 0.100 L water, its headspace contains approximately **0.20568 L air**. These dimensions and this capacity are modeling assumptions, not measured specifications for every nominal 9 oz cup.
- Total air includes both the air outside the cup and the headspace inside it. Approximately 1.594/2.585 L describes **outside-cup air only**.
- Exclude isolated hollow print compartments, the old external foam-box cavity, future pedestal space, and spaces filled with insulation. They are not part of this optical-cavity comparison; any connected compartments would need to be added to a complete thermal model.

```text
Cup outside displacement:
V_cup_outer = PI * H_outer / 12
              * (D_bottom^2 + D_bottom*D_top + D_top^2)

V_outside_air = V_empty_device_cavity - V_cup_outer
V_headspace   = V_cup_inner_capacity - 0.100 L
V_total_air   = V_outside_air + V_headspace
```

Convert cubic millimeters to liters by dividing by **1,000,000**. The empty-device volumes come from integrating smooth ellipsoidal/parabolic cavity cross-sections; lining seams, cover sag, and manufacturing tolerances are not resolved.

#### Comparison table

Use illustrative room-air density **1.20 g/L** and constant-pressure specific heat **1.005 J/(g*K)**. The 65/85-degree-C air temperatures below are comparison scenarios, not measured cavity temperatures, safe-use ratings, or claims that air follows the water temperature.

| Quantity | Existing Cup | New parabolic collector | New minus Cup |
| --- | --- | --- | --- |
| Empty optical cavity to comparison boundary | 1.966 L | 2.957 L | +0.992 L |
| Air outside cup | 1.594 L | 2.585 L | +0.992 L |
| Headspace inside cup above water | 0.206 L | 0.206 L | Same |
| **Total estimated air** | **1.799 L** | **2.791 L** | **+0.992 L** |
| Initial air mass at assumed room conditions | 2.159 g | 3.349 g | +1.190 g |
| Reference air heat capacity, `m*cp` | 2.170 J/K | 3.366 J/K | +1.196 J/K |
| Energy to warm initial air charge, 25 to 65 degrees C | 86.8 J | 134.6 J | +47.8 J |
| Energy to warm initial air charge, 25 to 85 degrees C | 130.2 J | 202.0 J | +71.7 J |
| Water-heating equivalent of the 25-to-85 air energy | 0.311 degrees C | 0.483 degrees C | +0.172 degrees C |
| 25-to-85 air energy averaged over 10 min | 0.217 W | 0.337 W | +0.120 W |

```text
m_air             = density_air * V_total_air
C_air_reference   = m_air * cp_air
Q_air_reference   = C_air_reference * (T_air_final - T_air_start)
water_equivalent  = Q_air_reference / 418
average_power     = Q_air_reference / heating_seconds
```

This is a constant-pressure sensible-heating comparison for one initial air inventory, suitable as an approximate scale for the unpressurized, imperfectly covered device. It is not a measurement of instantaneous stored internal energy in a fixed geometric volume: density changes and air can escape as it heats. A truly sealed, rigid dry-air parcel would use constant-volume specific heat instead, but that is not the proposed device. Do not seal the apparatus to create pressure.

**Rim-lining allowance:** The 0.2508 mm Mylar/bedding stack over the 250 mm opening adds approximately **0.01231 L** above the bare-support reference, and is already included in this table. The outside collar itself does not change optical-cavity volume.

For comparison, 100 g water warming from 25 to a **uniform** 85 degrees C requires about **25,080 J**. The corresponding initial-air budgets above are approximately **0.52%** and **0.81%** of that energy. Surface water at 85 degrees C with cooler water below does not establish that the water accumulated 25,080 J.

Do not interpret the water-equivalent row as a guaranteed temperature penalty. The air is heated through several paths, some air can transfer energy back to the cup, and energy diverted from the lamp would not necessarily all have entered the water otherwise.

#### Continuous leakage can matter much more

Heating new room air repeatedly is different from warming the air once. Estimate sensible ventilation loss using:

```text
P_vent = density_air * cp_air * air_flow_L_per_second
         * (T_exiting_air - T_room)

If N is the number of room-air-equivalent cavity volumes exchanged per minute:
air_flow_L_per_second = N * V_total_air / 60
```

For an **illustrative, unmeasured** exchange rate of one cavity volume per minute and exiting air 40 degrees C above room temperature:

| Sensible leakage example | Existing Cup | New parabolic collector |
| --- | --- | --- |
| Assumed exchange rate | 1 cavity volume/min | 1 cavity volume/min |
| Reference room-air flow | 1.799 L/min | 2.791 L/min |
| Approximate continuous heat loss | 1.45 W | 2.24 W |
| Energy over 10 minutes at those fixed conditions | 868 J | 1,346 J |

Actual exchange rates and air temperatures are unknown and need not be the same between designs. Equal volume-exchange rates are an illustration, not a prediction that a larger cavity necessarily leaks proportionally more. The film can reduce exchange but also reduce useful lamp transmission; it does not eliminate conduction, radiation, evaporation, or leakage through the access slits.

**Design implication:** Do not shrink the aperture solely to save the approximately 72 J initial-air difference. Prioritize useful optical capture, low solid thermal mass, safe thermal isolation, and controlled leakage/evaporation. The current height reduction preserves the 250 mm opening.

## 8. Student temperature-prediction formulas

### 8.1 Energy accounting

Use grams, joules, degrees Celsius, watts, and seconds consistently:

```text
m_water           ~= 100 g for the supplied 100 mL
cp_water          ~= 4.18 J/(g * degrees C)
C_water           = m_water * cp_water ~= 418 J/degrees C
temperature_gain  = T_final - T_start
Q_water           ~= 418 * temperature_gain
P_net_water       ~= 418 * temperature_gain / heating_seconds
```

`P_net_water` is the average energy accumulation rate in the water. It is not all the radiation absorbed by the device: energy also warms the cup/structure and escapes to the surroundings. Treating the full bulb rating as water heating would substantially overpredict temperature.

### 8.2 Approximate heating model and event inputs

The following lumped model approximates collection and heat loss over a calibrated temperature range:

```text
C_eff * dT/dt = eta * P_bulb - K * (T - T_room)

For constant eta, K > 0, and C_eff:

T(t) = T_room + eta*P_bulb/K
       + (T_start - T_room - eta*P_bulb/K) * exp(-K*t/C_eff)
```

| Symbol | Meaning | How students obtain it |
| --- | --- | --- |
| `T_start` | Initial water temperature, degrees C | Supervisor measurement for the team's actual water. |
| `T_room` | Room temperature, degrees C | Announced event condition. |
| `t` | Heating interval, seconds | Convert the announced minutes by multiplying by 60. |
| `P_bulb` | Electrical bulb rating, W | Announced bulb specification; not radiant power delivered to water. |
| `eta` | Effective collection/absorption fraction | Fit from practice; changes with lamp height/beam, aperture, optical profile, lining, cup, alignment, and film. |
| `K` | Effective heat-loss coefficient, W/degrees C | Fit from practice; changes with cover, insulation, airflow, evaporation, and temperature range. |
| `C_eff` | Effective thermally participating heat capacity, J/degrees C | Fit or estimate with experimental support; do not assume every gram of ABS/Mylar/adhesive tracks water temperature. |

Radiation and evaporation are not exactly linear losses, and cup/device temperatures differ from water temperature. Therefore this is a useful empirical approximation, not an exact physical simulation. If an explicit evaporation loss term is added, do not also count that same loss inside the fitted `K`.

The user-reported top/bottom temperature difference also violates the model's well-mixed-water assumption. For energy accounting, use the mass-weighted water temperature, approximately `T_mean = (m_top*T_top + m_bottom*T_bottom)/(m_top + m_bottom)` in a two-region approximation. For example, equal water masses at 85 and 65 degrees C average 75 degrees C, not 85 degrees C. Equal masses and a two-region profile are illustrative assumptions, not established properties of this cup. For score prediction, fit against the actual supervisor-like measurement rather than substituting the hottest surface reading or assuming the measured value equals `T_mean`.

The mathematical no-loss limit is `T = T_start + eta*P_bulb*t/C_eff` when `K = 0`. Do not use that limit as a realistic competition prediction without evidence.

### 8.3 Calculator-ready form

Students need not identify `eta`, `K`, and `C_eff` separately. Calibrate two combined quantities for each tested lamp-height/configuration combination:

```text
A   = eta * P_bulb / K       [degrees C]
tau = C_eff / K              [seconds]
q   = exp(-t / tau)

T_predicted = T_room + A*(1 - q) + (T_start - T_room)*q
```

`exp(x)` means `e^x` on the calculator. `A` is the modeled equilibrium rise above room temperature; `tau` controls the rate of approach. These are fitted parameters, not an instruction to run the device to equilibrium or to unsafe temperatures. One observed final temperature such as 77 degrees C cannot determine both values uniquely.

For example, **hypothetical** fitted values `A = 65 degrees C` and `tau = 300 s`, with `T_start = T_room = 25 degrees C` and `t = 600 s`, give:

```text
q           = exp(-600/300) = 0.135335
T_predicted = 25 + 65*(1 - 0.135335) = 81.20 degrees C
```

This example demonstrates calculator use only. The numbers are not calibrated parameters or a prediction for either device.

### 8.4 Building a usable calibration sheet

1. Select the final, safe, rule-compliant configuration, including cup support height, Mylar lining, insulation, and exact clear-cover/access arrangement.
2. Record several heating durations and repeat trials at each relevant bulb height. Use the same lamp/bulb family and consistent post-removal measurement timing. The 77-degree-C result alone is insufficient.
3. Fit `A` and `tau` using a spreadsheet or equivalent analysis before competition, and check predictions against trials not used for fitting. Keep the two-parameter model only if its errors are acceptably small; otherwise use validated measured tables within the tested range.
4. Prepare paper lookup tables of fitted parameters or directly measured gains, indexed by bulb height, wattage/model, duration, and configuration. Include starting/room temperature ranges and typical prediction error.
5. Interpolate only between nearby validated conditions. Do not assume inverse-square height scaling or proportional wattage scaling: the lamp reflector and bulb spectrum can invalidate both. Do not extrapolate an optimistic performance curve to claim a higher score.
6. Calibrate against the **post-removal temperature the supervisor records**, not only the hottest in-device reading. Keep removal delay consistent; include that delay in prediction error assessment.

Use bulb-bottom height above the Testing Surface as the event input, but also record the collector's elevation and lamp geometry in practice. The source-to-water and source-to-reflector distances change when a pedestal or box is added.

### 8.5 Tournament quick calculation

```text
1. Record announced lamp height, bulb specification, room temperature,
   and Heating Time.
2. Select the matching pretested configuration and calibration row.
   Complete all device adjustments during Device Setup Time.
3. Record the supervisor's actual starting water temperature.
4. Convert Heating Time to seconds.
5. Calculate q = exp(-t/tau), then:
   T_predicted = T_room + A*(1-q) + (T_start-T_room)*q
6. Apply only a previously validated measurement-delay correction, if used.
7. Submit the prediction in degrees Celsius before Heating Time ends.
   Do not touch the device or lamp during heating.
```

Do not add an extra delay correction if the calibration already predicts the same post-removal measurement protocol.

## 9. Strategy for maximizing the Thermodynamics event score

The goal is the highest **total score**, not the highest device temperature alone. According to rules 6.c-f, the exam, temperature gain, and prediction are normalized against the other teams:

```text
ES = 50 * (team written-test points / highest written-test points)

TG = max(0, measured_final_temperature - measured_starting_temperature)
TS = 30 * TG / highest_TG

PE = max(0, 1 - abs(measured_final_temperature - predicted_temperature)
                  / measured_final_temperature)
PS = 20 * PE / highest_PE

FS = ES + TS + PS
```

Use **degrees Celsius**, including the final-temperature denominator in `PE`, as specified by the rules. Do not change that denominator to Kelvin or replace `PE` with a different error metric. These expressions describe the unpenalized scores under ordinary nonzero-denominator conditions; use the official scoring procedure/spreadsheet for exceptional all-zero cases.

| Priority | Student action | Scoring reason |
| --- | --- | --- |
| Protect eligibility and compliance | Check size, materials, film access, water isolation, setup timing, and hands-off heating. | Construction penalties multiply both device scores by 0.7 per violation; competition penalties generally multiply them by 0.9 per violation, with specified violations zeroing scores. |
| Prepare for the written test | Practice the rulebook topics and organize permitted notes. | The exam contributes up to 50 points, equal to both device components combined. |
| Maximize repeatable temperature gain | Select the best safe measured configuration, not the largest aperture or hottest isolated trial. | Up to 30 points; final temperature alone is not the comparison if starting temperatures differ. |
| Predict honestly from calibration | Use actual starting temperature, announced conditions, and validated coefficients/tables. | Up to 20 points; a development goal is not a prediction. |
| Control handling and measurement delay | Rehearse insertion/removal and minimize variable cooling before measurement. | More repeatable final temperatures improve both useful gain and prediction accuracy. |

For illustration, if the measured final temperature is 80 degrees C, an exact prediction gives `PE = 1`, a prediction of 78 gives `PE = 0.975`, and a prediction of 75 gives `PE = 0.9375`. Their actual prediction scores still depend on the highest `PE` among all teams and any penalties.

**Success criterion:** demonstrate a safe, repeatable gain over the matched Cup baseline, submit a well-calibrated prediction on time, and protect the 50-point exam contribution. No aperture size, temperature target, or formula can guarantee first place because normalization depends on other teams' results.

## 10. Design Q&A: optics, heat losses, and materials

### Q: The new opening is wider than the Cup's. Will it actually direct light to a lower focal point?

**A:** Only if the incoming rays match the assumptions used to calculate the reflector. The new parabola's nominal focus is **21.96 mm above the cup support**, compared with **30 mm** for the Cup. That lower focus is correct for **parallel downward rays**. The Cup instead uses an ellipsoid designed for a nearby source at a specified position.

The actual bulb and lamp reflector produce a mixture of direct and redirected rays. The new parabola therefore does not bring all incoming light to one common focal point. Some radiation intercepted by the larger outer rings may hit the empty upper cup, heat the device, or escape instead of entering the water-containing region.

For illustration, the simplified bare-point-source calculation in section 6.4 places an outer-rim ray's axis crossing around **86.5 mm above the new device bottom**, not the intended **26 mm** target. The assumed water surface is only about **47 mm** above that bottom. This example assumes a source 400 mm above the device bottom and ignores the lamp reflector, coating/substrate effects, cup refraction, and obstructions; it demonstrates the focusing mismatch, not actual lamp performance. Raising the device on a box changes this geometry.

A wider opening and lower target are not inherently incompatible. However, the entire profile must be solved for the actual source, target, flat floor, and assembly constraints. A finite-source ellipsoid may be more appropriate, and satisfying those constraints may require changing the aperture or support geometry.

### Q: Does a wider aperture necessarily collect more useful heat?

**A:** No. The aperture increases from approximately **195 to 250 mm**, giving about **64% more projected opening area**, but not necessarily 64% more useful power. The added area must both receive lamp radiation and redirect it into a region where it heats the water. Light redirected onto empty plastic or the reflector structure is not equivalent to useful water heating.

The lamp's 215.9 mm reflector mouth is not a measured beam diameter at the collector. Characterize the actual beam and compare water-temperature gains rather than selecting aperture from lamp-mouth size alone.

### Q: Does the larger air volume take more heat as temperatures rise?

**A:** Yes, warming more air requires more energy, but distinguish **warming the initial air once** from **continually replacing warm air with cool room air**.

Under section 7.3's illustrative cup geometry, total air increases from about **1.80 to 2.79 L**, including rim-top Mylar/bedding. Heating one initial air charge from 25 to 85 degrees C requires approximately **130 versus 202 J**, a difference of **72 J**. That is equivalent to only about **0.17 degrees C** of sensible heating in 100 mL water, not a prediction that water will finish exactly 0.17 degrees C cooler. Actual air temperature is unmeasured and need not equal the hottest water temperature.

Continuous leakage can consume much more energy because incoming room air must repeatedly be warmed. Evaporation, conduction, radiation, and warming the ABS/lining/adhesive also matter. As temperatures rise, these losses generally increase; they are not determined by the cavity's air volume alone.

### Q: Does plastic wrap eliminate the larger device's heat-loss disadvantage?

**A:** No. The aperture-only film can reduce air exchange, but access slits still permit leakage, and film does not eliminate conduction or radiation. It can also reduce incoming useful radiation, collect condensation, or sag. Compare the same device with and without the exact proposed film arrangement, following section 6.7's handling and safety requirements.

### Q: Is the current larger parabolic device already an optimized replacement for the Cup?

**A:** No. It is an experimental geometric prototype with a larger aperture, explicit mirror allowance, a flat cup floor, and a wrap flange. Higher temperature or better score has not been demonstrated, and the finite-source focusing mismatch can offset its intended advantages.

The design objective is **the smallest collector that directs substantial additional radiation into the actual water region under the real lamp, with the added collection exceeding added thermal losses**. Use the existing Cup as the matched-condition control. Compare a recalculated finite-source ellipsoid with the parabola before claiming an improvement; neither size alone nor a nominal geometric focus establishes the best design.

### Q: How much higher/deeper is the current Mylar bowl than the Cup?

**A:** The former glass design was about 1 cm deeper, but the revised Mylar design is not:

| Height reference | Old Cup | Revised Mylar collector | Difference |
| --- | --- | --- | --- |
| Inside depth, cup-support surface to reflecting rim | 105 mm | 105.692 mm | **+0.692 mm** |
| Reflecting rim above each print bottom | 108 mm | 109.692 mm | **+1.692 mm** |
| Top of printed cover-support rim | No separate cover rim | 111.692 mm | 3.692 mm above old Cup's rim |
| Nominal lined clear-cover plane | No defined cover | 111.943 mm | 3.943 mm above old Cup's rim |
| Reflecting rim above a 101.6 mm-tall supplied cup | 3.4 mm | 4.092 mm | **+0.692 mm** |

These are relative to each device's own cup support/bottom, not its absolute installed height under the lamp. The new 78 mm flat floor permits the near-equal depth while retaining the 250 mm aperture and nominal water-midpoint focus.

There is no fixed energy loss per centimeter of bowl depth. If both device bottoms stay at the same Testing Surface elevation, the new upper rim is actually closer to the bulb. Raising either device on a box changes its absolute lamp distance. The focal target's height and where rays strike the water are separate from aperture height.

For illustration only, free-space irradiance from an ideal point source varies as `1/distance^2`; moving a surface farther away from 28 to 29 cm would reduce that irradiance by `1 - (28/29)^2`, approximately **6.8%**. This does not predict captured power for the actual lamp reflector, extended bulb, different apertures, or reflected rays inside the bowl. A measured beam profile or representative optical/thermal trials are needed.

### Q: Is Stickyart self-adhesive mirror sheet better than the 2 mil Mylar claiming 95% reflection?

**A:** There is no verified evidence that it reflects more useful lamp energy. The retrieved listing for [Stickyart ASIN B09NFFLQR8](https://www.amazon.com/dp/B09NFFLQR8) describes a flexible, self-adhesive PET mirror sheet for decoration/crafts, but supplies no measured reflectance in the information available. The direct Amazon page could not be fetched; the description came from indexed listing information.

Mylar is also polyester/PET film. The reflective coating, exposed surface, wavelength, and installed smoothness matter more than the name or film thickness alone. The selected Mylar's **95% claim is user-supplied and unverified**: without a wavelength range and test method, it does not establish performance under this heat lamp. Total reflected energy also differs from **specular reflection into the useful water region**; a bright but wrinkled or scattering sheet can be a poor focusing reflector.

Keep the 2 mil metallized Mylar as the current prototype choice, not a proven optical winner. Stickyart's demonstrated product feature is its adhesive backing, not superior reflectivity. Neither sheet eliminates the need for narrow gores on the doubly curved bowl (section 6.3). Compare actual water-temperature gain under matched conditions.

Visible mirror quality does not establish thermal-infrared reflectance or low emissivity. For insulation, check those properties separately. A reflective face must face an air space to act as a radiant barrier; bonding its back to ABS does not prevent conduction into the backing. In this collector, the exposed inward face borders the optical cavity, so an air gap behind the lining is not required merely for optical reflection.

### Q: Is 3M 468MP better than the 3M VHB 5925 foam tape for attaching the reflective sheet?

**A:** For a lightweight film on smooth, compatible surfaces, **468MP is the preferred candidate for trials**, not a guaranteed bond. It is a thin adhesive transfer layer without a foam carrier, suited to keeping the lining close to the intended profile. 5925 is conformable foam tape, useful for accommodating uneven surfaces but adding a thicker, compressible layer.

| Property | 3M 468MP | 3M VHB 5925 |
| --- | --- | --- |
| Construction | Acrylic transfer adhesive; approximately 5 mil / 0.13 mm without release liner | Acrylic foam tape |
| Published longer-term temperature resistance | **149 degrees C / 300 degrees F** under the manufacturer's stated conditions | **93 degrees C / 200 degrees F** under the manufacturer's stated conditions |
| Main limitation here | Needs smooth, compatible surfaces; follows print texture rather than leveling it | Added thickness/compression can alter the reflecting profile; hot-load creep still needs testing |

These are manufacturer test ratings, **not guaranteed holding temperatures for the assembled device**. They do not raise the service limits of the ABS, PET/coating, supplied cup, or XPS. 468MP is intended for metals and high-surface-energy plastics; verify the exact ABS surface and mirror backing. Do not assume reliable bonding to polyethylene, polypropylene, silicone, or a rough/contaminated surface.

Do not stack 468MP onto Stickyart's existing adhesive expecting to improve its heat rating: the original adhesive remains a possible failure layer. Test the complete actual material stack.

### Q: Why can double-sided tape release in summer heat, as with a dashcam?

**A:** A common mechanism is **heat-induced adhesive creep under sustained load**, especially when leverage places an edge in peel. This is not necessarily complete loss of tack or melting. Surface contamination, poor initial contact, incompatible plastics, aging, and product authenticity can also affect the bond; the reported dashcam experience does not identify a specific failure cause or establish that 5925 failed.

The reflective sheet has much less suspended weight than a dashcam, but curved film can spring back and peel its edges. Check for edge lift, sliding, bubbles, wrinkles, and coating separation after repeated representative heating/cooling cycles. A passing adhesive rating alone does not establish device reliability.

### Q: How should 468MP be installed, and does it change the mirror-thickness allowance?

**A:** Make a small trial bond on the actual ABS and film backing first. Clean and dry both surfaces using a method compatible with their suppliers' instructions; avoid solvents that attack ABS or the mirror coating. Apply near room temperature (3M gives an ideal range of approximately **16-38 degrees C**), press firmly and uniformly, and allow **24-72 hours of room-temperature dwell before initial heated trials**, following the current manufacturer's instructions. This is pressure-sensitive adhesive bond-strength buildup, not a chemical cure.

Remove the release liner; it is not part of the installed stack. Use a single even adhesive layer without ridges or overlaps, keep the reflecting face clean, and follow section 6.3's gore layout. Do not use the adhesive as a substitute for smoothing the printed mounting surface.

Nominal 2 mil Mylar plus approximately 0.13 mm 468MP is about **0.18 mm**, compared with the current CAD allowance of **0.2508 mm** (0.0508 mm film plus 0.20 mm bedding). These are nominal values, not an installed measurement. **No CAD allowance is changed by this Q&A**: measure the bonded stack and update `additional_adhesive_thickness` and exports if required. Test progressively under supervision; stop for odor, distortion, slipping, or delamination as required by section 6.5.

### Q: Can I prototype with two connected cutouts instead of assembling 32 loose petals?

**A:** Yes. These separate quick-prototype templates use **two connected panels, each with six wide fingers** (12 total). Cut five relief notches per panel, stopping at the marked optical rim; retain the **3 mm outer handling band** so the fingers stay connected. The broader fingers are an approximate fit and may wrinkle, gap, or overlap more than the original 32-petal lining. They are for fast construction trials, not a demonstrated optical improvement.

- [Heat Collection Cup: two-panel prototype PDF](ThermoDynamicsHeatCollectionCup-Mylar-Prototype-TwoPanels-Letter.pdf).
- [Parabolic Mirror Collector: two-panel prototype PDF](ThermoDynamicsParabolicMirrorCollector-Mylar-Prototype-TwoPanels-Letter.pdf).

Each PDF has **five US Letter landscape pages**: one instruction/overview page, two full-size paper tiles for panel A, and two for panel B. Print every page once at **100% / Actual Size**, not Fit/Shrink. Check the 100 mm ruler, join each pair of paper tiles using the registration crosses and **10 mm duplicated overlap**, then trace onto the film backing.

Dry-fit paper first. Keep the connecting band outside the optical opening and loose while attaching the fingers inward; snip/trim its outer edge locally if it pulls the film out of shape. Fully cutting through the band separates the fingers. These prototype patterns omit the original 15 mm exterior wrap tabs; secure the narrow band with compatible adhesive/tape without obstructing the aperture. Keep the cup floor/well unlined. The original 32-petal PDFs and all CAD dimensions remain unchanged.

## 11. Earlier support-box fit (dimensions superseded by section 12)

### 11.1 Outside dimensions and fit

**The requested target is interpreted as 285 mm = 28.5 cm, not 285 cm.** The event maximum remains 300 mm in every dimension. The existing **11 in = 279.4 mm square lid/nominal box** already fits the tighter target, so no aperture reduction or compulsory skirt reduction is needed. With an explicit **2 mm finish allowance per outside face**, modeled width/depth is **283.4 mm**, leaving 1.6 mm below the target and 16.6 mm below the event limit. Include tape, seams, fasteners, feet, and film edges in a physical final measurement; this allowance is a budget, not proof of actual dimensions.

The circular rim is **262.677 mm bare / 263.179 mm lined**, so the square lid controls footprint. The locating skirt is smaller still. If a smaller box/lid is wanted, change `box_outer_width` and re-export the box-specific mesh; the optical aperture, floor, and focus do not depend on that parameter. Invalid combinations assert instead of shrinking the reflector.

| Box construction | 1-inch walls, default STL | 1.5-inch walls, separate STL | 1/2-inch walls, parameter option |
| --- | --- | --- | --- |
| Nominal outside width/depth | 279.4 x 279.4 mm | 279.4 x 279.4 mm | 279.4 x 279.4 mm |
| Actual nominal wall thickness | 25.4 mm | 38.1 mm | 12.7 mm |
| Clear square inside opening | 228.6 x 228.6 mm | 203.2 x 203.2 mm | 254.0 x 254.0 mm |
| Printed locating skirt outside width/depth | 227.6 x 227.6 mm | 202.2 x 202.2 mm | 253.0 x 253.0 mm |
| Skirt clearance to foam, per side | 0.5 mm | 0.5 mm | 0.5 mm |
| Bowl diameter immediately below seating plane | 224.6 mm | 199.2 mm | 235.876 mm |
| Bowl clearance to foam, per side | 2 mm | 2 mm | 9.062 mm |
| Box-top seating plane above collector bottom | 81.957 mm | 62.215 mm | 91.492 mm |
| Bare printed cover-support plane above box top | 29.735 mm | 49.477 mm | 20.200 mm |
| Finished clear-cover plane above box top | 29.986 mm | 49.728 mm | 20.451 mm |

The 250 mm aperture and 262.677 mm bare rim cannot sink completely into either thick-wall inside opening. The square lid therefore seats **lower on the bowl**, leaving the upper aperture above the box. With thinner walls, seating is limited by the smooth rim collar: the CAD keeps its bottom at least **2 mm above the printed lid's upper surface**, rather than allowing a collision or changing the optical curve.

**Default remains 1-inch walls.** This sits **19.743 mm deeper** than the 1.5-inch-wall version. A 1/2-inch box permits another **9.535 mm** of insertion before the collar clearance limits seating. Set `box_wall_thickness = 12.7`, adjust `box_floor_thickness` to the actual base, and re-export for that box; neither existing STL fits its larger opening correctly. Thin 6.35 mm walls are also parameter-checked, but strength, heat suitability, and the lid's larger unsupported span need physical evaluation.

The integrated lid is **3.2 mm thick**. Its **6 mm-deep locating skirt** has **2.4 mm walls** and slides inside the box opening; the square lid rests on the foam's top edges. There is no commercial cooler or thermos. The locator is not a clamp: verify finished ABS dimensions after shrinkage and trim foam accurately without forcing the print.

### 11.2 Choosing height and cutting the box

Do not confuse **box outside height** with the height of the collector's bottom above the Testing Surface. Part of the bowl hangs below the seating lid:

```text
collector_bottom_elevation = box_outside_height - seating_plane_z
nominal_lined_height = box_outside_height + (111.942819 - seating_plane_z)
height_with_finish_reserve = nominal_lined_height + 2 * 2
height_with_finish_reserve <= 285 mm
```

| Height example / geometric limit | 1-inch walls | 1.5-inch walls | 1/2-inch walls |
| --- | --- | --- | --- |
| Nominal lined height with a 175 mm-tall box | 204.986 mm | 224.728 mm | 195.451 mm |
| Nominal lined height with a 240 mm-tall box | 269.986 mm | **289.728 mm: rejected** | 260.451 mm |
| Maximum nominal box height for 285 mm target, including 4 mm finish reserve, rounded down | 251.01 mm | 231.27 mm | 260.54 mm |

The CAD uses a **175 mm outside-height box** as an explicit preview/clearance assumption, not a required final height. Change `box_outer_height` before previewing a different box. Its default floor-board thickness is **25.4 mm**; change `box_floor_thickness` if using a different base. Assertions check floor clearance and the total assembled-height target. Neither value adds foam geometry to the STL.

The earlier **175 mm collector-bottom elevation is no longer allowed** by the tighter target: 175 + 111.943 + 4 = **290.943 mm** including finish reserve. The maximum nominal collector-bottom elevation is approximately **169.057 mm**. This is different from the default **175 mm box outside height**, which remains valid for all three examples. The printed part alone is **111.692 mm high**. Round cut heights downward and remeasure rather than rounding a maximum upward.

To keep the outside footprint correct with a simple butt-joint wall layout, use two opposite wall panels spanning **279.4 mm**, and the two panels between them spanning the **inside width** from the table. These dimensions exclude adhesive-joint thickness: deduct the measured joint thickness as needed to maintain the finished outside size. If using a full-width bottom board with walls standing on it, wall-panel height is `finished_box_height - actual_bottom_board_thickness`; a different joint layout needs its own cut allowance. Measure the assembled box before permanently fitting the lid.

### 11.3 Files and thermal limitations

- `ThermoDynamicsParabolicMirrorCollector.stl`: default fit for **25.4 mm / 1-inch walls**.
- `ThermoDynamicsParabolicMirrorCollector-Box1p5in.stl`: separate fit for **38.1 mm / 1.5-inch walls**.
- Both come from `ThermoDynamicsParabolicMirrorCollector.scad`, which defaults to `box_wall_thickness = 25.4`. Set `box_wall_thickness = 38.1` to export the 1.5-inch variant; re-export rather than globally scaling a mesh.
- Set `show_box_preview = true` to see a ghosted box. The foam is a reference only and is never part of the printable STL.
- The seating plane differs between variants. Do not mix a wall-thickness-specific mesh with the wrong box opening and assume it will locate correctly.
- The skirt/lid adds substantial ABS area and an outward print overhang. The downward rim collar also starts above the lid, so provide removable support beneath it rather than starting the collar in midair. Check supports, warping, print-bed capacity, and finished flatness. Remove all manufacturing supports before use.

| Exported printed part, excluding foam/Mylar/adhesive/tape | 1-inch-wall default | 1.5-inch-wall variant |
| --- | --- | --- |
| Overall STL bounds | 279.4 x 279.4 x 111.692 mm | 279.4 x 279.4 x 111.692 mm |
| Solid geometry volume, including smooth 15 mm rim collar | 377.09 cm3 | 402.68 cm3 |
| Estimated ABS mass at 1.04 g/cm3 | 392 g | 419 g |

Both exports are single watertight, consistently oriented solids. Horizontal mesh sections confirm a smooth 15 mm outside rim with no groove or retaining lip, and that the seating lid and locating skirt stay outside the mirror mounting cavity. The flat floor is now 78 mm across. Parameter checks cover both exported wall thicknesses, thinner-wall options, and reject oversized width/height or invalid lining. A specular ray check verifies the ideal parallel-ray focus and samples the faceted reflecting surface; this does not model actual lamp rays, cup refraction, or film wrinkles. These are geometry checks, not thermal certification or proof of maximum collected heat.

The additional lid and collar mass is outside the optical cavity and will not necessarily reach the water temperature, but it can conduct and store heat. Include the finished box/lid/collar in calibration rather than reusing collector-only temperature predictions.

**This is a mechanical fit design, not approval of XPS near the heat source.** Keep XPS out of the optical cavity and away from direct lamp exposure, but do not assume the lid alone guarantees adequate thermal shielding. FOAMULAR NGX's published maximum service temperature is approximately **74 degrees C**. Measure the foam/ABS contact temperatures and respect the exact board's service rating with an appropriate margin; the foam's hot-side temperature is not established by the water temperature. Foil tape alone is not a conductive thermal break, and fiberglass-backed heat-shield tape remains prohibited. Do not perform powered testing until the selected materials and shielding arrangement are suitable.

The lid/skirt and rim collar stay outside the mirror mounting cavity, so they do not change its air volume; rim-top Mylar/bedding is included in section 7.3. Air in the surrounding support box is a separate thermal compartment, and total thermal behavior and prediction calibration can change. Select box height by safe, representative lamp testing, not by automatically filling the size allowance.

## 12. Revised bulb-plus-reflector design and 10 mm deeper cover

### 12.1 Matched trial and likely causes

The latest reported trial starts both devices at 18.2 degrees C: the Cup
finishes at 50.0 degrees C and the old Collector at 43.5 degrees C. The exact
gains are **31.8 and 25.3 degrees C**, respectively, not 32 and 26.5. The
Collector trails by **6.5 degrees C**, or **20.4% of the Cup's gain**. For 100 g
of water this represents approximately 2,717 J less accumulated water energy,
equivalent to 4.53 W over 10 minutes or 3.02 W over 15 minutes. Heating duration
was not supplied for this particular comparison.

The strongest geometric difference is the incident-ray assumption. The Cup
already uses a nearby-source ellipsoid; the previous Collector used a true
parallel-ray parabola. A nearby incandescent bulb produces divergent direct
rays. Its metal lamp reflector contributes a separate distribution of
redirected rays, not necessarily parallel and not all apparently originating
at the filament. A larger opening does not correct the wrong wall slopes.
Some old outer-ring paths miss the water even after reflection.

Dry upper-cup interception alone is not proof of wasted energy: the supplied
cup is clear, and a ray can pass through its dry wall and then enter the water
surface. The geometric comparison therefore checks entry into the water
volume, not merely an axis crossing or a first dry-wall hit. Actual cup/water
refraction, wavelength-dependent absorption and reflection remain unmodeled.

Other plausible contributors are different installed water-to-lamp distances,
lining wrinkles/seams, hot ABS/adhesive mass, cover transmission/condensation,
and continuous air/evaporation losses. Equal Mylar layer count controls neither
surface accuracy nor all these losses. The initial air inventory alone is too
small to explain the observed gap (section 7). The matched trial supports
changing the optical assumption, but does not uniquely separate these causes.

There is also a substantial structural difference: the existing Cup STL has
about **279.0 cm3 of solid material / 290 g ABS**, versus the old default
Collector's approximately **377.1 cm3 / 392 g** (using 1.04 g/cm3). Before the
rim-gap fill in section 12.6, the revised default Collector was approximately
**375.2 cm3 / 390 g** because the square lid offsets much of the smaller bowl's
material saving. The solid rim backing adds further material. Do not claim
these revisions solve the solid-thermal-mass disadvantage. As a scale example
only, 100 g extra ABS warming 20 degrees C with an assumed specific heat of
1.3 J/(g*K) stores 2,600 J, comparable to the reported water-energy deficit.
The actual participating mass, specific heat and component temperature
changes are unknown; this is not attribution of the measured loss to ABS.

### 12.2 Rulebook and actual lamp interpretation

The original supplied rulebook was reread at PDF pages 61-63, printed B56-B58:
rule 4.a requires a downward-facing clamp lamp with metal reflector and an
untinted 100-125 W heat bulb, excluding LED, halogen and ceramic; rule 4.c
measures height to the **bottommost bulb point above the Testing Surface**.
The height ranges are 400-500 mm in 50 mm steps at Regionals, 400-550 mm in
50 mm steps at States, and 400-650 mm in 10 mm steps at Nationals. No rule
asserts a parallel beam or specifies the metal reflector's optical profile.

The supplied bulb screenshot identifies a Sylvania A21 E26, nominal 116 W,
130 V incandescent traffic/rough-service listing. Its physical filament size,
filament-to-glass-tip offset, installed electrical power and suitability as the
supervisor's required heat bulb are not established by that listing alone.
The fixture image gives an 8.5-inch / 215.9 mm mouth and a 4.25-inch / 107.95 mm
dimension; it does not supply an internal optical cross-section, filament
position, beam map, spectral reflectance or collimation specification.

The CAD therefore exposes `bulb_bottom_above_table = 400` and a **provisional**
`filament_above_bulb_bottom = 30`, both in mm. It solves the source height
relative to the installed collector using the box height and its box-specific
seating plane. Do not equate 400 mm above the table with 400 mm above the cup
or collector bottom. Measure the actual offset before adopting a lamp-specific
setting. Changing a CAD setting requires re-exporting the mesh and templates;
the existing print does not refocus when the competition height changes.

### 12.3 Shape, depth and unchanged water-relative target

The reflecting profile is now the lower branch of a finite-source ellipsoid:

```text
S = nominal filament height above collector bottom
F = cup support + internal floor allowance + water_depth/2
a = (distance from lower mirror edge to F
     + distance from lower mirror edge to S) / 2
c = (S - F) / 2
b = sqrt(a^2 - c^2)
z_center = (S + F) / 2
z(r) = z_center - a*sqrt(1 - (r/b)^2)
```

The aperture is derived at the requested rim height instead of forcing the
old 250 mm opening onto a finite-source curve. The shell still uses the local
normal offset for the actual lining/bedding allowance.

| Parameter | Previous Collector | Revised, 1-inch walls | Revised, 1.5-inch walls |
| --- | --- | --- | --- |
| Clear optical aperture | 250 mm | **209.337 mm** | **207.989 mm** |
| Mirror depth above cup support | 105.692 mm | **115.692 mm** | **115.692 mm** |
| Reflecting rim above print bottom | 109.692 mm | **119.692 mm** | **119.692 mm** |
| Printed cover-support plane | 111.692 mm | **121.692 mm** | **121.692 mm** |
| Nominal finished cover plane | 111.943 mm | **121.943 mm** | **121.943 mm** |
| Finished cover above assumed cup top | 6.343 mm | **16.343 mm** | **16.343 mm** |
| Flat cup support diameter / height | 78 / 4 mm | **Unchanged** | **Unchanged** |
| Assumed 100 mL water surface above print bottom | 46.926 mm | **Unchanged** | **Unchanged** |
| Target above support / print bottom | 21.963 / 25.963 mm | **Unchanged** | **Unchanged** |
| Bare circular outside rim diameter | 262.677 mm | **222.519 mm** | **221.181 mm** |
| Square lid / overall print footprint | 279.4 mm square | **Unchanged** | **Unchanged** |
| Box seating plane above print bottom | 81.957 / 62.215 mm | **101.492 mm** | **91.982 mm** |
| Finished assembly height with 175 mm box | 204.986 / 224.728 mm | **195.451 mm** | **204.961 mm** |
| Curved lining area | Approximately 748 cm2 | **674.4 cm2** | **670.7 cm2** |
| Printed solid volume / estimated ABS mass, before rim-gap fill | 377.1 cm3 / 392 g, default | **375.2 cm3 / 390 g** | **379.2 cm3 / 394 g** |

Thus the requested **10 mm depth increase raises the cover relative to the cup,
not the water or its target**. The box seating plane changes too: the complete
device need not become 10 mm taller above the table. Both meshes are
279.4 x 279.4 x 121.692 mm. Include the same finish reserve and verify the
entire assembly, not merely the mesh, against the 300 mm rule limit.

Do not add a cup riser to compensate for the new rim. That would move the
water away from its intended target. These are nominal clearances for the
assumed 101.6 mm-tall cup, not a guarantee against film sag or every cup size.
Retain the hot-sag/access checks and preinstalled passive slit arrangement
from section 6.7; the extra clearance does not make a sealed sheet accessible
or permit later manual cover adjustment.

### 12.4 Checks against the bulb AND lamp reflector

An ideal axial-source check confirms that reflected rays on the revised
analytical curve aim at the unchanged water midpoint. This is only the
direct-source component, not a model of the whole lamp.

A separate deterministic 3D ray comparison used an extended emitter
(illustrative 8 mm radius, 10 mm height), direct radiation, and one reflection
from a downward-opening **assumed** metal paraboloid with a 215.9 mm mouth.
It varied reflector depth between 80 and 107.95 mm, filament position between
35 and 75 mm below the reflector vertex, and legal bulb-bottom heights
400, 500 and 650 mm. It traced up to three subsequent collector reflections
and tested intersection with the 100 mL water frustum. Assumed lamp/Mylar
reflectances were 0.85/0.95, not measured product specifications. Both designs
used their own installed elevations on the same 175 mm-tall box.

At 400 mm bulb-bottom height, illustrative revised/old geometric water-entry
ratios were:

| Assumed reflector depth / filament drop below vertex | Revised / old |
| --- | --- |
| 80 / 35 mm | **0.90** |
| 80 / 55 mm | **1.12** |
| 107.95 / 35 mm | **1.02** |
| 107.95 / 55 mm | **1.88** |
| 107.95 / 75 mm | **2.09** |

These are **sensitivity examples, not predicted temperature gains**, and are
not all favorable. The reduced collector can lose to the old parabola when
the fixture redirects much of its light into a nearly axial field. Its
advantage is much stronger for divergent fields, consistent with the reason
the nearby-source Cup may be outperforming the old Collector. Actual
reflector ribbing/scatter, spectral absorption, refraction, occlusion,
heat transfer and cooling are not calibrated by this calculation.

Consequently, a single ellipsoid cannot be claimed to optimally focus both
the extended bulb and every reflector-returned ray. The revised design is a
testable finite-source correction with more cover clearance, not proof it
will beat the Cup. A measured beam/angular map or the fixture's real optical
cross-section is needed before claiming a fixture-specific optimum.

### 12.5 Current files and next physical comparison

- `ThermoDynamicsParabolicMirrorCollector.scad`: revised editable source.
- `ThermoDynamicsParabolicMirrorCollector.stl`: default 25.4 mm-wall box.
- `ThermoDynamicsParabolicMirrorCollector-Box1p5in.stl`: 38.1 mm-wall box.
- `ThermoDynamicsParabolicMirrorCollector-Mylar-Letter.pdf` and
  `ThermoDynamicsParabolicMirrorCollector-Mylar-Prototype-TwoPanels-Letter.pdf`:
  regenerated default-wall 32-petal and two-panel templates.
- `ThermoDynamicsParabolicMirrorCollector-Box1p5in-Mylar-Letter.pdf` and
  `ThermoDynamicsParabolicMirrorCollector-Box1p5in-Mylar-Prototype-TwoPanels-Letter.pdf`:
  corresponding templates for the slightly different thick-wall optical curve.

All four PDFs have five Letter landscape pages; print at Actual Size / 100%
and verify the 100 mm ruler. Select the matching wall variant. The Cup
geometry and its templates are unchanged. **`MylarParabolicMirrorCollector.3mf`
is an existing legacy slicer project, not regenerated CAD. Replace its old
collector objects with the revised STL and reslice; do not print its old
embedded models or reuse cached toolpaths.**

The CAD still reserves **0.0508 mm total reflective film plus 0.20 mm bedding**.
The latest observation says both devices have two Mylar layers but does not
give each layer's installed thickness. Two layers each 2 mil would total
0.1016 mm, not the current 0.0508 mm. Measure the actual combined stack and
change/re-export if necessary; no unverified thickness increase was assumed.

Compare against the unchanged Cup using the same bulb/reflector, bulb-bottom
height, volume, cup geometry, duration, room/start temperatures, cover
arrangement and removal/measurement delay. Record the **absolute water
elevation** as well as lamp settings. Alternate trial order and repeat.
Keep the target in the water-containing region, but reject local plastic
overheating; ideal focus is not a thermal safety certification. Confirm
material limits and cup clearance under supervision before a full-duration
trial. No new measured temperature improvement is claimed.

### 12.6 Solid rim-to-lid backing for printing

The upper outer rim now joins the square lid with **continuous solid annular
backing**, rather than a thin hanging collar separated from the lid. Filling
from the existing mirror mounting surface outward also removes the hidden
annular pocket that could trap slicer supports. The backing overlaps the lid
within its thickness and does not extend below the box seating plane.

This changes only exterior structure: the optical curve, aperture, focal
target, water position, box fit, cover height and approximately 16.3 mm cup
clearance are unchanged. Existing revised Mylar templates still fit; their
15 mm outside tabs use the upper portion of the now-taller straight rim.
Both STL variants include the backing. Other overhangs, particularly beneath
the square lid, still need slicer-specific consideration; this is not a claim
that the entire part prints without supports.

| Filled-rim printed part | 1-inch box walls | 1.5-inch box walls |
| --- | --- | --- |
| Solid volume | 408.05 cm3 | 466.35 cm3 |
| Estimated ABS mass at 1.04 g/cm3 | 424 g | 485 g |
| Added ABS versus the preceding hollow-rim revision | Approximately 34 g | Approximately 91 g |

The thicker backing trades additional material and thermal mass for removal
of the inaccessible support pocket. Include it in heating calibration rather
than assuming the previous thermal results remain unchanged.

## References

- Supplied 2027 Division B Rules Manual, Thermodynamics B, B56-B58: construction section 3; competition area section 4; device procedure section 5, Part II; scoring section 6.
- [Official 2027 Rules page](https://www.soinc.org/rules-2027).
- [Official Thermodynamics event page](https://www.soinc.org/thermodynamics-b), which states that the current Rules Manual takes precedence over supporting resources.
- [FOAMULAR NGX 150 product data sheet](https://mcprod.idi-insulation.com/media/pdfresources/1004637_data_sheet.pdf): approximately 74-degree-C maximum service temperature; verify the exact selected board and current manufacturer documentation.
- User-supplied "Clamp Lamp with Reflector" dimension image, product number 0151: reference fixture dimensions only; manufacturer/model and electrical rating not independently verified.
- User-selected 2 mil Mylar; exact product/coating remains unverified. Earlier Vehipa glass-tile plan and 0.04-inch thickness are superseded. BOMEI PACK foil-tape screenshots and the reported 77-degree-C `Cup` trial at 400 mm / 110 W remain user-supplied references.
- [Stickyart flexible self-adhesive PET mirror sheet, ASIN B09NFFLQR8](https://www.amazon.com/dp/B09NFFLQR8): indexed listing description only; direct retrieval failed, and no measured reflectance was verified.
- [3M 468MP technical data sheet](https://multimedia.3m.com/mws/media/2522783O/3m-adhesive-transfer-tape-468mp.pdf): transfer adhesive, surface compatibility, application temperature, and qualified temperature-resistance data. User-supplied purchase screenshot identifies a 4 in x 5 yd roll; delivered material/authenticity not independently verified.
- [3M VHB 5925 product information](https://www.3m.com/3M/en_US/p/d/b40072038/): acrylic foam construction and qualified temperature-resistance data. User-supplied purchase screenshot identifies 1/2 in x 18 ft rolls; delivered material/authenticity not independently verified.
- Local construction references: `ThermoDynamicsHeatCollectionBowl.scad`, `ThermoDynamicsHeatCollectionCup.scad`, and `ThermoDynamicsCupRiser15mm.scad`.
