# TD Device Design: Maximize Heat Collection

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

**Collector implications:** The current 280 mm collector envelope is 64.1 mm wider than this lamp's nominal reflector mouth, or 32.05 mm farther out on each side when centered. This does not establish whether the collector's outer area is illuminated: beam size and intensity depend on the bulb, lamp reflector, and separation. Map the illuminated footprint at the collector rim and water-region heights at representative legal bulb heights before changing the collector aperture.

Measure the installed bulb-bottom position, lamp-rim position, and lowest surrounding hardware separately. Continue using the **bulb bottom**, not the lamp reflector rim or its 4.25-inch dimension, as the rules' height reference. The lamp reflector also redirects light, so the complete incident field cannot be modeled as rays from a single bare-bulb point focus.

## 2. Design objective and current direction

Maximize repeatable water temperature gain while preserving accurate final-temperature prediction, safe cup handling, and rule compliance.

Use a passive, upward-opening reflector around a removable, unmodified cup, with a flat circular cup floor. The requested new prototype uses a **parabolic mirror-front envelope**, ABS construction, 5 x 5 mm glass mirror tiles, and a flat rim supporting clear food wrap **across the aperture only**. Additional insulation and an external box/pedestal are later integration work.

The existing ellipsoidal designs remain unchanged as comparison baselines. **A parabola focuses parallel axial rays, not all rays from a nearby lamp.** An ideal ellipsoid instead redirects rays between two point foci; neither idealization completely describes an extended bulb inside a lamp reflector or transmission through a plastic cup. Section 6 defines the requested parabolic prototype, its nominal focus, and the limits of the available evidence.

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

## 6. New parabolic glass-tile prototype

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

Use a **70 mm diameter unlined flat ABS floor**, supporting an assumed exterior cup base up to 60 mm across with 5 mm radial margin. Keep tiles, uneven tape overlaps, and adhesive ridges off this standing surface.

Coordinates refer to the **intended installed mirror front**, with `r` measured from the central axis, `z0 = 4 mm` at the flat floor, and `r0 = 35 mm` at its edge:

```text
F = target above the flat support = 21.9631 mm
f = [F + sqrt(F^2 + r0^2)] / 2   = 31.6417 mm

z(r) = z0 + (r^2 - r0^2) / (4*f), for r >= r0
virtual vertex = z0 - r0^2/(4*f) = -5.6787 mm
geometric focus = virtual vertex + f = 25.9631 mm
```

The virtual vertex is below the flat support and is not printed. Simply setting the parabola's focal length to half the water depth would put the focus in the wrong place once the center is replaced with a flat cup floor.

### 6.3 Mirror thickness compensation and selected dimensions

The specified **0.04 in = 1.016 mm** tile thickness must not shrink a cavity that was already designed to the final optical surface. The SCAD instead offsets the ABS mounting surface **outward and downward along the surface normal** from that intended front surface. A further **0.20 mm normal allowance** is provisionally reserved for additional adhesive/bedding; determine whether the supplied tile thickness already includes its factory backing before adding more adhesive.

```text
m = r / (2*f)
outward/downward unit normal = [m, -1] / sqrt(1 + m^2)

ABS mounting surface = mirror-front point + 1.216 mm * normal
ABS outer surface    = mirror-front point + (1.216 + 2.4) mm * normal
```

This is not a uniform 1.016 mm horizontal radius increase. Sloping walls require a normal offset. Individual rigid tiles only approximate the smooth envelope: cut the flexible sheet backing into narrow strips or separate tiles so both directions of curvature can be accommodated. Do not bend glass or leave unsecured cut edges. Use proper eye/hand protection if glass cutting is unavoidable.

| New prototype parameter | Selected/calculated value |
| --- | --- |
| Finished clear aperture | **250 mm** |
| Flat cup floor | **70 mm diameter**, top **4 mm** above print bottom |
| ABS shell normal thickness | **2.4 mm**, approximately six nominal 0.4 mm extrusion widths |
| Glass thickness allowance | **1.016 mm** |
| Additional adhesive allowance | **0.20 mm**, provisional |
| Shell outside diameter, excluding wrap flange | **256.452 mm** |
| Circular outside diameter, including wrap flange | **264.452 mm** |
| Overall printed width/depth with box seating lid | **279.4 x 279.4 mm**; see section 11 |
| Printed height / flat wrap-support plane | **119.774 mm** |
| Finished film plane with glass and bedding over the rim | **120.990 mm**, using the same 1.216 mm lining allowance |
| Installed mirror-front rim height | **117.774 mm** |
| Wrap flange clear opening / flat radial bonding width | **250 mm / 7.226 mm** |
| Smooth outside rim / glass-wrap height | **15 mm vertically below the printed rim top** |
| Outside rim collar radial wall thickness | **2.4 mm** |
| Rubber-band groove / retaining lip | **None**; smooth cylindrical outside surface |
| Finished film plane above mirror-front rim | **3.216 mm**; bare printed support is 2 mm above it |
| Finished film plane above assumed cup top | **15.390 mm** |
| Minimum modeled wrap-to-cup clearance | **10 mm**, checked by a CAD assertion |
| Cup top with assumed 101.6 mm exterior height | **105.6 mm** above device bottom |
| Nominal focus above device bottom | **25.963 mm** |
| Design assembly target | At most **296 mm** per dimension, leaving 4 mm total margin within the 300 mm rule limit |
| Curved lining area | Approximately **785 cm2**, excluding seams and waste |
| Nominal tile count | Approximately **3,141** 5 x 5 mm tiles by area; allow about **3,700** with cutting/seam waste |
| Earlier collector-only volume, before box seating lid | Approximately **235.37 cm3**; the added square lid/skirt increases this |
| Earlier collector-only ABS mass estimate | Approximately **245 g** before the box lid/skirt, at assumed 1.04 g/cm3; slicer settings and filament determine actual mass |

The floor is not tiled. Its narrow perimeter transition joins the mounting surface below the tile's intended front edge. The wrap flange is a continuous flat annulus outside the 250 mm clear opening; it does not put a printed lid over the aperture. The STL contains ABS only; glass, adhesive, plastic film, water, and focus markers are not printable geometry.

The box integration in section 11 supersedes the earlier thin-wall-box concept: an **11-inch outside-width XPS box** with **1-inch or 1.5-inch walls** supports an integrated square lid lower on the bowl. Its wide upper rim remains above the foam box. The printed part includes the lid/locating skirt, not the foam box or loose insulation. Elevating the collector changes its distance to the lamp and requires fresh calibration.

### 6.4 Why 250 mm is the starting size, not a proven optimum

For the same flat floor and nominal focus, aperture changes both curved area and depth:

| Finished aperture | Mirror rim above print bottom | Curved lining area | Approximate cavity volume below rim | Glass-only mass estimate |
| --- | --- | --- | --- | --- |
| 220 mm | 89.9 mm | 551 cm2 | 1.80 L | 140 g |
| **250 mm** | **117.8 mm** | **785 cm2** | **3.01 L** | **199 g** |
| 280 mm | 149.2 mm | 1,075 cm2 | 4.75 L | 273 g |

Areas assume a smooth paraboloid; glass masses assume 1.016 mm of solid glass at 2.5 g/cm3 and exclude adhesive/backing. Cavity volumes are geometric air-space volumes before subtracting the cup, not additional water volumes.

**Only the cup contains 100 mL of water.** A larger reflector primarily adds air and solid material, not more water. For the 250 mm cavity, roughly 3 L of air has only about **3.6 J/K** heat capacity at ordinary room conditions, whereas 100 g water has about **418 J/K**. The glass tiles are roughly **167 J/K** and the earlier collector-only ABS geometry including the wrap flange roughly **318 J/K**, before adding the box lid/skirt, using illustrative heat capacities of 0.84 and 1.3 J/(g*K). Those material properties are estimates, and the entire solid will not necessarily reach one uniform temperature during a trial, but their thermal mass is a much larger concern than trapped air. Convection and evaporation remain separate losses.

The 250 mm aperture is 34.1 mm larger than the 215.9 mm lamp-reflector mouth, leaving **17.05 mm extra radius**. This is a practical first-test allowance, not a calculated beam cutoff. Moving to 280 mm adds about **37% curved glass area/mass** while increasing the available annular projected collecting area by about **28%**, and uses insulation space. Prefer the larger size only if its added rings demonstrably deliver enough useful radiation to the water.

The aperture-only wrap adds a real geometric lower bound: with this fixed cup floor, cup height, and focus, at least **245.74 mm clear aperture** is needed to place the wrap 10 mm above the cup. Thus **250 mm is the smallest of these round-number candidates meeting the selected wrap-clearance target**, not merely an arbitrary match to lamp diameter. The 220 mm candidate is an uncovered comparison only; its rim would be below the cup top. A 240 mm aperture would also fail the 10 mm wrap-clearance target. The SCAD rejects insufficient clearance rather than exporting a misleading covered assembly.

Define a measurable "wide enough" criterion: select the smallest aperture that achieves at least **95% of the largest safe candidate's matched-condition temperature gain**, with repeatability taken into account. Use matched interchangeable annular masks fixed before setup ends as an initial optical screen, then compare actual smaller designs because masks do not remove structural thermal mass. Measure the lamp's footprint at each candidate rim height; different aperture sizes have different rim heights.

**Finite-source limitation:** The nominal parabola cannot guarantee actual lamp rays meet the requested water midpoint. For illustration, ideal specular reflection from the 250 mm design with a bare on-axis point source at `z = 400 mm` gives an axis crossing around **90 mm** for a ray striking the outer rim, rather than the nominal **26.0 mm** target. This ignores the lamp reflector, cup refraction, glass, and obstructions, so it is not a performance prediction; it demonstrates why geometric focus alone is insufficient. Real lamp-reflector rays may be closer to parallel, but their distribution must be measured. If most useful rays diverge from the bulb, the existing finite-source ellipsoidal approach deserves an A/B comparison rather than assuming a parabola is superior.

The glass tiles may be rear-silvered: the actual reflecting coating can lie behind the exposed glass and rays refract through it. The model's front-surface envelope is therefore a **mechanical placement approximation**, not an exact optical coating model. Tile seams, 5 mm flat facets, infrared absorption/transmission, and adhesive/backing properties require testing. Decorative visible-light mirrors are not automatically better heat collectors than smooth foil.

### 6.5 Selected materials and limitations

| Material | User-supplied specification / purpose | Design treatment |
| --- | --- | --- |
| ABS filament | Print the collector shell and flat floor. | 2.4 mm nominal shell and 4 mm floor; use filament-specific printer settings and manufacturer temperature data. Nominal extrusion widths do not guarantee finished thickness or strength. |
| Vehipa glass mirror mosaic tiles | Screenshot: **5 x 5 mm**, 18,000-piece self-adhesive mirror-tile option; user-specified **0.04 in thickness**. | Reserve 1.016 mm thickness plus provisional additional bedding; line only the curved wall. Verify actual thickness, backing, adhesion, and heat suitability. |
| BOMEI PACK aluminum foil tape | Screenshot selection/title: **6 in x 30 yd** (152.4 mm x 27.432 m). Image also shows a 3-inch roll; verify the delivered width. Label: **3.15 mil** thickness, approximately **0.080 mm**, with layer basis unconfirmed. | Use outside the ABS as a proposed reflective/sealing skin. The thickness label is not a verified adhesive-inclusive assembly thickness or temperature rating. |
| Clear plastic food wrap | User-requested aperture cover; brand, polymer, thickness, and service-temperature limits not supplied. | Span the top opening only, supported by the flat rim. Do not wrap the whole device, touch the water, or assume visible clarity means infrared transparency. See section 6.7 for cup access and safety conditions. |
| Bulk insulation, later | Not selected. | Foil tape alone is not substantial bulk insulation. Use only nonhazardous, heat-compatible material; no fiberglass, mineral wool, asbestos, prohibited commercial cooler/thermos, or vacuum device. Keep it outside useful light paths. |
| Additional mirror adhesive, if needed | Not selected; 0.20 mm provisional bedding allowance. | Must be compatible with ABS and mirror backing, fully cured before use, and rated for measured service temperatures. Recalculate the offset if the installed thickness changes. |

User-provided purchase link: [Amazon ASIN B0C6Q4Q8V2](https://www.amazon.com/dp/B0C6Q4Q8V2). The page could not be retrieved for independent product matching; the two screenshots are the sources for the mirror/tape descriptions above. Do not assume one link identifies both products.

**Thermal safety:** A reported 77 degrees C bulk water temperature does not establish safe cup, ABS, or adhesive temperatures. Local illuminated surfaces can be much hotter. The supplied party cup's polymer and safe-use temperature are unknown. Verify supplier compatibility and supervise short, progressively longer practice trials; stop for softening, distortion, odor, loosening, or adhesive failure. Do not deliberately concentrate radiation on exposed plastic or look into reflected lamp light. Do not add a team sensor to the competition device; practice-only surface-temperature measurements must be removed before impound/testing.

**Water stratification reported by the user:** The upper water may reach about **85 degrees C** while the bottom remains around **60-70 degrees C**. These are supplied approximate values, not independently verified measurements. If confirmed, they reduce the expected cup-bottom thermal exposure relative to assuming uniform 85-degree-C water, but do not establish the temperature of the cup underside, ABS, mirror backing, or insulation hot face. Lamp-facing surfaces may still be hotter than either water region. A bottom-water temperature of 70 degrees C would leave only about 4 degrees C to FOAMULAR NGX's published approximately 74-degree-C maximum service temperature; this is not sufficient evidence to approve the proposed hot-side foam placement.

An 85-degree-C surface reading is **not equivalent to 85-degree-C average water temperature or a guaranteed supervisor-recorded final temperature**. Compare designs using the same measurement location, instrument, removal delay, and permitted handling. Do not stir or otherwise manipulate the competition cup/water beyond what the rules permit. Reproduce the supervisor's measurement procedure in practice.

### 6.6 CAD deliverables and acceptance

- **Editable source:** `ThermoDynamicsParabolicMirrorCollector.scad`.
- **Printable shell with box lid:** `ThermoDynamicsParabolicMirrorCollector.stl` defaults to 1-inch foam walls; `ThermoDynamicsParabolicMirrorCollector-Box1p5in.stl` is the separate 1.5-inch-wall version. Both use an 11-inch outside box width.
- OpenSCAD preview shows ghosted continuous lining, water, and nominal focus; these references are excluded from STL export. The preview does not represent individual glass tiles.
- Change cup parameters and re-export if measured internal dimensions differ. Change tile/bedding parameters if the assembled lining thickness differs. Do not scale the STL globally: scaling also changes cup fit, focus, and thickness allowances.
- Print upright with the flat base on the bed. The near-floor wall rises at only about **29 degrees above horizontal**, steepening toward the rim, and the wrap flange adds an outward overhang; obtain slicer-specific support/overhang guidance for ABS. Supports and brim, if used, are manufacturing aids to remove, not extra competition geometry. Avoid sanding away the calculated mirror backing offset.
- Verify finished dimensions after ABS shrinkage, flat-floor stability with the actual cup, secure heat-compatible tiles, dry water isolation, and timed cup removal before powered comparisons.
- The earlier collector-only mesh had approximately **264.452 x 264.452 x 119.774 mm** bounds. The integrated box lid increases the print footprint to **279.4 x 279.4 mm**, without changing the collector's 119.774 mm height or its optical cavity. This verifies nominal geometry, not thermal safety or performance.
- Parameter checks cover the default design, a 280 mm aperture, and a cylindrical-cup calculation; insufficient wrap clearance, an oversized assembly, and a cup overfill are explicitly rejected.

### 6.7 Aperture-only plastic-wrap cover

The film spans the **250 mm opening** above the glass-covered rim. The printed annular support is at **z = 119.774 mm** and is **7.226 mm wide**. Allowing the same 1.016 mm glass plus 0.20 mm bedding on top places the nominal finished film plane at **z = 120.990 mm**. Drape the film perimeter down over the outside edge, rather than wrapping the entire body. Its purpose is to reduce bulk air exchange and associated convection/evaporation losses; it does not eliminate heat loss.

The outside rim is now a **smooth 15 mm-tall vertical collar**, with **no rubber-band groove or retaining lip**. The 15 mm dimension replaces the earlier 20 mm vertical glass-wrap strip; it is not the radial wall thickness or the top-landing width. The full top landing and smooth outer surface remain available for glass wrap. The collar has a **2.4 mm radial wall thickness** and ends at **z = 104.774 mm**.

In the default 1-inch-wall version, the collar bottom clears the square printed lid's upper surface by approximately **14.90 mm**. Both wall-thickness variants include this collar. The optical shape, clear aperture, box seating fit, and printed bounding dimensions are unchanged; the extra rim glass adds 1.216 mm to the assumed finished assembly height. A rubber band is **not mechanically captured** on the smooth rim; secure film retention must be checked separately rather than relying on the removed groove.

The flexible backing may follow the rim, but the individual glass tiles cannot bend. Separate or cut backing strips as needed and fit individual tiles around the transition without forcing glass around a sharp corner. The 7.226 mm printed top landing accommodates one nominal 5 mm tile row; the 15 mm vertical surface spans three nominal tile heights before accounting for seams and edge clearance. Do not rely on pressure from a band to retain loose tiles. The preview's continuous lining is a placement reference, not a simulation of individual tiles over the rim.

| Optional low-stretch band starting fit, without a groove | Specification |
| --- | --- |
| Suggested material | Thin, unreinforced silicone band with a service rating suitable for measured rim temperature; verify actual composition |
| Suggested band width | Approximately **3 mm / 1/8 inch**; no dedicated band seat is provided |
| Starting relaxed laid-flat length | Approximately **381 mm / 15 inches** |
| Corresponding relaxed loop circumference | Approximately **762 mm / 30 inches** |
| Bare smooth-rim circumference | Approximately **831 mm / 32.71 inches**, before glass/film/band-thickness allowance |
| Nominal extension around bare rim | Approximately **9.0%**; installed glass increases this, and actual force depends on band material and cross-section |

These are starting fit dimensions, not a tested holding-force or temperature certification. Do not confuse laid-flat length with loop diameter or circumference. Test on a cool, empty device first, using the least tension that securely holds the film. Remove print burrs or support residue, protect sharp glass edges, and verify that the film and band do not tear or slip off the smooth rim. Do not carry the device by the band or film.

Keep the film taut but unstressed, allow for thermal slackening, and keep it away from sharp glass edges. With the rim-top glass allowance, nominal clearances are **15.390 mm above the assumed cup rim** and **74.064 mm above the initial water surface**. Use **5 mm maximum downward sag** as an initial assembly acceptance target, rechecked hot; this is a design target, not a film rating. Nothing, including softened film, may touch the water. Keep all film/tape edges within the assembled 296 mm design target. Stretch the band clear of the glass edge during installation rather than dragging it over the tiles.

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
| Cup-support-to-optical-rim depth | 105.0 mm | 113.8 mm | About 8.8 mm deeper. The new wrap plane is 115.8 mm above its cup support. |
| Lower curved-wall tangent angle | 30.4 degrees above horizontal | 28.9 degrees above horizontal | Similar near the floor. |
| Upper-rim tangent angle | 78.7 degrees above horizontal | 63.1 degrees above horizontal | New upper wall is less vertical. Neither profile has one constant wall angle. |
| Nominal focus above cup support | 30.0 mm | 21.96 mm | New target is about 8.0 mm lower, based on the provisional 100 mL cup calculation. |
| Incident-ray assumption | Point source 170 mm above rim | Parallel axial rays | The nearby lamp can favor the ellipsoid; verify actual installed source location. |
| Flat cup support | Closed floor beneath a 70 mm cup well | Explicit 70 mm flat standing disk | Flat support is retained and made explicit, not newly invented. |
| Mirror thickness | No dedicated glass allowance | 1.016 mm glass plus 0.20 mm provisional bedding | Preserves the intended new mirror-front envelope mechanically. |
| Aperture-cover attachment | No dedicated flat wrap flange | 7.226 mm radial flat wrap flange | Supports an aperture-only film cover, subject to the access/safety conditions in section 6.7. |
| Empty cavity to optical rim | About 1.97 L | About 3.01 L | About 53% larger; excludes the cup. |
| Empty cavity to bare printed wrap plane | No dedicated wrap plane | About 3.11 L | Includes the original 2 mm gap; rim-top glass increases this to about 3.17 L. |
| Illustrative air outside the cup | About 1.59 L to old rim | About 2.74 L to new wrap | Excludes air inside the cup above the water; see section 7.3 for total air. Assumes the same exterior cup: 60 mm base, 76.2 mm mouth, 101.6 mm height, with a linear taper. |

The existing ellipse's source focus is 278 mm above the insert's own bottom. Matching a 400 mm bulb/source reference would place that bottom about 122 mm above the Testing Surface, ignoring the difference between bulb bottom and effective emitter. Measure the actual foam-box installation rather than assuming that the source is always at its design focus.

**Intended improvements:** more potentially illuminated aperture, a cup-depth-based nominal target, explicit tile allowance, and a dedicated cover rim. **Not demonstrated:** higher absorbed power, lower total heat loss, more accurate prediction, or a temperature above 77 degrees C. Increased material mass and the finite-source focusing mismatch can make the new prototype worse. A finite-source ellipsoidal revision is a candidate if measurements confirm that the parabolic assumption is unsuitable.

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

**Reference result before glass is added over the top rim:** The new design contains approximately **1.14 L more air** than the Cup under the assumptions below. Heating one initial air charge from 25 to 85 degrees C requires approximately **83 J more**, equivalent to only **0.20 degrees C** of sensible heating in 100 mL water. The later rim-top glass correction is shown below. This comparison does not predict the actual change in final water temperature. Repeated warm-air leakage, evaporation, and the glass/ABS thermal mass can have much larger effects than heating the initial air charge.

#### Volume assumptions and boundaries

- Old Cup boundary: cavity from its cup-support floor to its optical rim. No extra cover gap is assumed because this CAD has no defined wrap flange.
- Reference new boundary: lined bowl cavity to the original bare printed wrap-support plane, 2 mm above its mirror-front rim, before adding glass over the rim top.
- Both use the same illustrative exterior cup frustum: bottom diameter 60 mm, mouth diameter 76.2 mm, height 101.6 mm. Its outer displaced volume is approximately **0.37181 L**.
- The provisional internal cup frustum from section 6.1 has capacity **0.30568 L**; after adding 0.100 L water, its headspace contains approximately **0.20568 L air**. These dimensions and this capacity are modeling assumptions, not measured specifications for every nominal 9 oz cup.
- Total air includes both the air outside the cup and the headspace inside it. The earlier approximately 1.59/2.74 L figures describe **outside-cup air only**.
- Exclude isolated hollow print compartments, the old external foam-box cavity, future pedestal space, and spaces filled with insulation. They are not part of this optical-cavity comparison; any connected compartments would need to be added to a complete thermal model.

```text
Cup outside displacement:
V_cup_outer = PI * H_outer / 12
              * (D_bottom^2 + D_bottom*D_top + D_top^2)

V_outside_air = V_empty_device_cavity - V_cup_outer
V_headspace   = V_cup_inner_capacity - 0.100 L
V_total_air   = V_outside_air + V_headspace
```

Convert cubic millimeters to liters by dividing by **1,000,000**. The empty-device volumes come from integrating the current smooth ellipsoidal/parabolic cavity cross-sections; individual tiles, seams, film sag, and manufacturing tolerances are not resolved.

#### Comparison table

Use illustrative room-air density **1.20 g/L** and constant-pressure specific heat **1.005 J/(g*K)**. The 65/85-degree-C air temperatures below are comparison scenarios, not measured cavity temperatures, safe-use ratings, or claims that air follows the water temperature.

| Quantity | Existing Cup | New parabolic collector | New minus Cup |
| --- | --- | --- | --- |
| Empty optical cavity to comparison boundary | 1.966 L | 3.110 L | +1.144 L |
| Air outside cup | 1.594 L | 2.738 L | +1.144 L |
| Headspace inside cup above water | 0.206 L | 0.206 L | Same |
| **Total estimated air** | **1.799 L** | **2.943 L** | **+1.144 L** |
| Initial air mass at assumed room conditions | 2.159 g | 3.532 g | +1.373 g |
| Reference air heat capacity, `m*cp` | 2.170 J/K | 3.550 J/K | +1.380 J/K |
| Energy to warm initial air charge, 25 to 65 degrees C | 86.8 J | 142.0 J | +55.2 J |
| Energy to warm initial air charge, 25 to 85 degrees C | 130.2 J | 213.0 J | +82.8 J |
| Water-heating equivalent of the 25-to-85 air energy | 0.311 degrees C | 0.510 degrees C | +0.198 degrees C |
| 25-to-85 air energy averaged over 10 min | 0.217 W | 0.355 W | +0.138 W |

```text
m_air             = density_air * V_total_air
C_air_reference   = m_air * cp_air
Q_air_reference   = C_air_reference * (T_air_final - T_air_start)
water_equivalent  = Q_air_reference / 418
average_power     = Q_air_reference / heating_seconds
```

This is a constant-pressure sensible-heating comparison for one initial air inventory, suitable as an approximate scale for the unpressurized, imperfectly covered device. It is not a measurement of instantaneous stored internal energy in a fixed geometric volume: density changes and air can escape as it heats. A truly sealed, rigid dry-air parcel would use constant-volume specific heat instead, but that is not the proposed device. Do not seal the apparatus to create pressure.

**Rim-top glass correction:** The current design reserves glass/bedding over the rim, raising the assumed film plane another **1.216 mm**. For a 250 mm clear opening, this adds approximately **0.0597 L** of headspace. Total new air becomes about **3.003 L**, and the illustrative 25-to-85 air energy becomes about **217.3 J**, rather than 213.0 J. The corrected difference versus the Cup is about **87.1 J**, or **0.208 degrees C** of equivalent water heating. This small correction does not change the main thermal conclusion. The below-rim collar itself remains outside the optical cavity.

For comparison, 100 g water warming from 25 to a **uniform** 85 degrees C requires about **25,080 J**. The corresponding initial-air budgets above are approximately **0.52%** and **0.85%** of that energy. Surface water at 85 degrees C with cooler water below does not establish that the water accumulated 25,080 J.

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
| Reference room-air flow | 1.799 L/min | 2.943 L/min |
| Approximate continuous heat loss | 1.45 W | 2.37 W |
| Energy over 10 minutes at those fixed conditions | 868 J | 1,420 J |

Actual exchange rates and air temperatures are unknown and need not be the same between designs. Equal volume-exchange rates are an illustration, not a prediction that a larger cavity necessarily leaks proportionally more. The film can reduce exchange but also reduce useful lamp transmission; it does not eliminate conduction, radiation, evaporation, or leakage through the access slits.

**Design implication:** Do not shrink the collector solely to save the approximately 83 J initial-air difference. Prioritize useful optical capture, low solid thermal mass, safe thermal isolation, and controlled leakage/evaporation, then select the aperture using matched physical tests.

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
| `C_eff` | Effective thermally participating heat capacity, J/degrees C | Fit or estimate with experimental support; do not assume every gram of ABS/glass tracks water temperature. |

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

1. Select the final, safe, rule-compliant configuration, including cup support height, tile lining, insulation, and exact film/access arrangement.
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

## 10. Design Q&A: wider aperture, lower focus, and larger air volume

### Q: The new opening is wider than the Cup's. Will it actually direct light to a lower focal point?

**A:** Only if the incoming rays match the assumptions used to calculate the reflector. The new parabola's nominal focus is **21.96 mm above the cup support**, compared with **30 mm** for the Cup. That lower focus is correct for **parallel downward rays**. The Cup instead uses an ellipsoid designed for a nearby source at a specified position.

The actual bulb and lamp reflector produce a mixture of direct and redirected rays. The new parabola therefore does not bring all incoming light to one common focal point. Some radiation intercepted by the larger outer rings may hit the empty upper cup, heat the device, or escape instead of entering the water-containing region.

For illustration, the simplified bare-point-source calculation in section 6.4 places an outer-rim ray's axis crossing around **90 mm above the new device bottom**, not the intended **26 mm** target. The assumed water surface is only about **47 mm** above that bottom. This example assumes a source 400 mm above the device bottom and ignores the lamp reflector, glass/cup refraction, and obstructions; it demonstrates the focusing mismatch, not actual lamp performance. Raising the device on a pedestal changes this geometry.

A wider opening and lower target are not inherently incompatible. However, the entire profile must be solved for the actual source, target, flat floor, and assembly constraints. A finite-source ellipsoid may be more appropriate, and satisfying those constraints may require changing the aperture or support geometry.

### Q: Does a wider aperture necessarily collect more useful heat?

**A:** No. The aperture increases from approximately **195 to 250 mm**, giving about **64% more projected opening area**, but not necessarily 64% more useful power. The added area must both receive lamp radiation and redirect it into a region where it heats the water. Light redirected onto empty plastic or the reflector structure is not equivalent to useful water heating.

The lamp's 215.9 mm reflector mouth is not a measured beam diameter at the collector. Characterize the actual beam and compare water-temperature gains rather than selecting aperture from lamp-mouth size alone.

### Q: Does the larger air volume take more heat as temperatures rise?

**A:** Yes, warming more air requires more energy, but distinguish **warming the initial air once** from **continually replacing warm air with cool room air**.

Under section 7.3's illustrative cup geometry, total air increases from about **1.80 to 3.00 L**, including the later rim-top glass allowance. Heating one initial air charge from 25 to 85 degrees C requires approximately **130 versus 217 J**, a difference of **87 J**. That is equivalent to only about **0.21 degrees C** of sensible heating in 100 mL water, not a prediction that water will finish exactly 0.21 degrees C cooler. Actual air temperature is unmeasured and need not equal the hottest water temperature.

Continuous leakage can consume much more energy because incoming room air must repeatedly be warmed. Evaporation, conduction, radiation, and warming added glass/ABS also matter. As temperatures rise, these losses generally increase; they are not determined by the cavity's air volume alone.

### Q: Does plastic wrap eliminate the larger device's heat-loss disadvantage?

**A:** No. The aperture-only film can reduce air exchange, but access slits still permit leakage, and film does not eliminate conduction or radiation. It can also reduce incoming useful radiation, collect condensation, or sag. Compare the same device with and without the exact proposed film arrangement, following section 6.7's handling and safety requirements.

### Q: Is the current larger parabolic device already an optimized replacement for the Cup?

**A:** No. It is an experimental geometric prototype with a larger aperture, explicit mirror allowance, a flat cup floor, and a wrap flange. Higher temperature or better score has not been demonstrated, and the finite-source focusing mismatch can offset its intended advantages.

The design objective is **the smallest collector that directs substantial additional radiation into the actual water region under the real lamp, with the added collection exceeding added thermal losses**. Use the existing Cup as the matched-condition control. Compare a recalculated finite-source ellipsoid with the parabola before claiming an improvement; neither size alone nor a nominal geometric focus establishes the best design.

### Q: Is the new collector about 1 cm deeper, and how much lamp energy does that lose?

**A:** The old Cup's optical rim is **108 mm above its device bottom**, versus **117.774 mm** for the new mirror rim, a difference of **9.774 mm**. The new wrap-support rim is **119.774 mm** above its bottom. Measured from the cup-support floor rather than the device bottom, optical depths are **105 versus 113.774 mm**.

There is no fixed energy loss per centimeter of bowl depth. If both device bottoms stay at the same Testing Surface elevation, the new upper rim is actually closer to the bulb. Raising either device on a box changes its absolute lamp distance. The focal target's height and where rays strike the water are separate from aperture height.

For illustration only, free-space irradiance from an ideal point source varies as `1/distance^2`; moving a surface farther away from 28 to 29 cm would reduce that irradiance by `1 - (28/29)^2`, approximately **6.8%**. This does not predict captured power for the actual lamp reflector, extended bulb, different apertures, or reflected rays inside the bowl. A measured beam profile or representative optical/thermal trials are needed.

## 11. Eleven-inch XPS support box and integrated seating lid

### 11.1 Outside dimensions and fit

**11 in = 279.4 mm.** Specify the **finished outside width and depth**, not the internal opening, as **279.4 x 279.4 mm**. This leaves **20.6 mm total allowance per dimension**, or 10.3 mm on each side when centered, within the 300 mm rule limit. Include tape, seams, fasteners, film edges, and attachments in the finished measurement. The square printed seating lid uses this same footprint.

| Box construction | 1-inch walls | 1.5-inch walls |
| --- | --- | --- |
| Finished outside width/depth | 279.4 x 279.4 mm | 279.4 x 279.4 mm |
| Actual nominal wall thickness | 25.4 mm | 38.1 mm |
| Clear square inside opening | 228.6 x 228.6 mm | 203.2 x 203.2 mm |
| Printed locating skirt outside width/depth | 227.6 x 227.6 mm | 202.2 x 202.2 mm |
| Skirt clearance to foam, per side | 0.5 mm | 0.5 mm |
| Bowl diameter immediately below seating plane | 224.6 mm | 199.2 mm |
| Bowl clearance to foam, per side | 2 mm | 2 mm |
| Box-top seating plane above collector bottom | 86.675 mm | 66.030 mm |
| Bare printed wrap-support plane above box top | 33.099 mm | 53.743 mm |
| Finished film plane with rim-top glass above box top | 34.315 mm | 54.959 mm |

The 250 mm aperture and 264.452 mm wrap rim cannot sink completely into either inside opening. A lid flush with the aperture would require cutting away/reprofiling the upper foam walls. Instead, the implemented square lid seats **lower on the bowl**, leaving the wide upper aperture exposed above the box. This preserves full nominal foam-wall thickness and leaves the optical profile and water target unchanged.

**Default: 1-inch walls.** The wider inside opening lets the collector sit **20.645 mm deeper** than in the 1.5-inch-wall box, leaving 33.099 mm of printed wrap-rim height, or 34.315 mm to the film over the assumed glass layer, above the box. The seating calculation uses the deepest position maintaining the selected **2 mm bowl-to-foam clearance per side** below the lid; do not lower it further without revising the box clearance or cutting the walls.

The integrated lid is **3.2 mm thick**. Its **6 mm-deep locating skirt** has **2.4 mm walls** and slides inside the box opening; the square lid rests on the foam's top edges. There is no commercial cooler or thermos. The locator is not a clamp: verify finished ABS dimensions after shrinkage and trim foam accurately without forcing the print.

### 11.2 Choosing height and cutting the box

Do not confuse **box outside height** with the height of the collector's bottom above the Testing Surface. Part of the bowl hangs below the seating lid:

```text
collector_bottom_elevation = box_outside_height - seating_plane_z
finished_height = box_outside_height + (120.990 - seating_plane_z)
```

| Height example / geometric limit | 1-inch walls | 1.5-inch walls |
| --- | --- | --- |
| Finished height with a 175 mm-tall box | 209.315 mm | 229.959 mm |
| Finished height with a 240 mm-tall box | 274.315 mm | 294.959 mm |
| Maximum nominal box height for the 296 mm design target | 261.685 mm | 241.041 mm |
| Box height placing the collector bottom 175 mm above the Testing Surface | 261.675 mm | 241.030 mm |

The CAD uses a **175 mm outside-height box** as an explicit preview/clearance assumption, not a required final height. Change `box_outer_height` before previewing a different box. Its default floor-board thickness is **25.4 mm**; change `box_floor_thickness` if using a different base. Assertions check floor clearance and the total assembled-height target. Neither value adds foam geometry to the STL.

With the collector bottom elevated by 175 mm, either wall variant reaches **295.990 mm total height** including rim-top glass/bedding. The different required box heights above are why the earlier 175 mm support calculation must not be used directly as the wall-panel height. The printed part alone remains 119.774 mm high.

To keep the outside footprint correct with a simple butt-joint wall layout, use two opposite wall panels spanning **279.4 mm**, and the two panels between them spanning the **inside width** from the table. These dimensions exclude adhesive-joint thickness: deduct the measured joint thickness as needed to maintain the finished outside size. If using a full-width bottom board with walls standing on it, wall-panel height is `finished_box_height - actual_bottom_board_thickness`; a different joint layout needs its own cut allowance. Measure the assembled box before permanently fitting the lid.

### 11.3 Files and thermal limitations

- `ThermoDynamicsParabolicMirrorCollector.stl`: default fit for **25.4 mm / 1-inch walls**.
- `ThermoDynamicsParabolicMirrorCollector-Box1p5in.stl`: separate fit for **38.1 mm / 1.5-inch walls**.
- Both come from `ThermoDynamicsParabolicMirrorCollector.scad`, which defaults to `box_wall_thickness = 25.4`. Set `box_wall_thickness = 38.1` to export the 1.5-inch variant; re-export rather than globally scaling a mesh.
- Set `show_box_preview = true` to see a ghosted box. The foam is a reference only and is never part of the printable STL.
- The seating plane differs between variants. Do not mix a wall-thickness-specific mesh with the wrong box opening and assume it will locate correctly.
- The skirt/lid adds substantial ABS area and an outward print overhang. The downward rim collar also starts above the lid, so provide removable support beneath it rather than starting the collar in midair. Check supports, warping, print-bed capacity, and finished flatness. Remove all manufacturing supports before use.

| Exported printed part, excluding foam/glass/tape | 1-inch-wall default | 1.5-inch-wall variant |
| --- | --- | --- |
| Overall STL bounds | 279.4 x 279.4 x 119.774 mm | 279.4 x 279.4 x 119.774 mm |
| Solid geometry volume | 369.25 cm3 | 394.84 cm3 |
| Estimated ABS mass at 1.04 g/cm3 | 384 g | 411 g |

Both exports are single watertight, consistently oriented solids. Horizontal mesh sections confirm that the seating lid and locating skirt do not intrude into the original mirror mounting cavity; the flat 70 mm cup floor and aperture-only wrap rim are retained. Parameter checks cover both wall thicknesses and reject an over-height assembly. These are geometry checks, not thermal certification.

The additional lid and collar mass is outside the optical cavity and will not necessarily reach the water temperature, but it can conduct and store heat. Include the finished box/lid/collar in calibration rather than reusing collector-only temperature predictions.

**This is a mechanical fit design, not approval of XPS near the heat source.** Keep XPS out of the optical cavity and away from direct lamp exposure, but do not assume the lid alone guarantees adequate thermal shielding. FOAMULAR NGX's published maximum service temperature is approximately **74 degrees C**. Measure the foam/ABS contact temperatures and respect the exact board's service rating with an appropriate margin; the foam's hot-side temperature is not established by the water temperature. Foil tape alone is not a conductive thermal break, and fiberglass-backed heat-shield tape remains prohibited. Do not perform powered testing until the selected materials and shielding arrangement are suitable.

The lid/skirt and rim collar stay outside the mirror mounting cavity, so they do not change its air volume; the separate rim-top glass correction is included in section 7.3. Air in the surrounding support box is a separate thermal compartment, and total thermal behavior and prediction calibration can change. Select box height by safe, representative lamp testing, not by automatically filling the 300 mm height allowance.

## References

- Supplied 2027 Division B Rules Manual, Thermodynamics B, B56-B58: construction section 3; competition area section 4; device procedure section 5, Part II; scoring section 6.
- [Official 2027 Rules page](https://www.soinc.org/rules-2027).
- [Official Thermodynamics event page](https://www.soinc.org/thermodynamics-b), which states that the current Rules Manual takes precedence over supporting resources.
- [FOAMULAR NGX 150 product data sheet](https://mcprod.idi-insulation.com/media/pdfresources/1004637_data_sheet.pdf): approximately 74-degree-C maximum service temperature; verify the exact selected board and current manufacturer documentation.
- User-supplied "Clamp Lamp with Reflector" dimension image, product number 0151: reference fixture dimensions only; manufacturer/model and electrical rating not independently verified.
- User-supplied Vehipa mirror-tile and BOMEI PACK foil-tape product screenshots, 0.04-inch mirror-thickness requirement, and reported 77-degree-C `Cup` trial at 400 mm / 110 W.
- Local construction references: `ThermoDynamicsHeatCollectionBowl.scad`, `ThermoDynamicsHeatCollectionCup.scad`, and `ThermoDynamicsCupRiser15mm.scad`.
