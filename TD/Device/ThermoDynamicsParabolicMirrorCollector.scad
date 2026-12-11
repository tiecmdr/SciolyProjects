// Dimensions describe the installed mirror front, not the unlined ABS cavity.
// Historical filename: the revised finite-source profile is an ellipsoid.
// A nearby bulb is not a parallel beam; calibrate the effective source distance.
// The lamp reflector adds other ray directions; this is not its exact beam.

// Previous mirror depth was 105.692 mm; add 10 mm above the unchanged floor.
mirror_depth_above_support = 115.692019;
flat_floor_diameter = 78;
floor_thickness = 4;
abs_wall_thickness = 2.4;
reflective_film_thickness = 2 * 0.0254;
additional_adhesive_thickness = 0.2;
assembly_dimension_target = 285;
assembly_finish_allowance = 2;
wrap_rim_extra_width = 4;
wrap_clearance_above_mirror = 2;
wrap_rim_shell_overlap = 2.4;
minimum_wrap_cup_clearance = 15;
wrap_lining_skirt_height = 15;

// Box dimensions are OUTSIDE dimensions. Re-export when wall thickness changes.
box_outer_width = 11 * 25.4;
box_wall_thickness = 25.4;
box_outer_height = 175;
box_floor_thickness = 25.4;
box_bowl_clearance = 2;
box_rim_backing_margin = 2;
box_lid_thickness = 3.2;
box_skirt_depth = 6;
box_skirt_wall = 2.4;
box_skirt_clearance = 0.5;
show_box_preview = false;

// Provisional INTERNAL cup measurements; replace with the actual cup.
cup_inner_bottom_diameter = 50;
cup_inner_top_diameter = 74;
cup_inner_height = 100;
cup_internal_floor_above_support = 1;
cup_outer_height = 101.6;
maximum_cup_base_diameter = 60;
water_volume_ml = 100;

// Rule 4.c measures the bulb bottom above the Testing Surface, not the rim.
bulb_bottom_above_table = 400;
// Provisional filament offset; measure the installed bulb, not its glass tip.
filament_above_bulb_bottom = 30;

profile_step = 0.25;
$fn = 360;

cup_bottom_radius = cup_inner_bottom_diameter / 2;
cup_taper =
    (cup_inner_top_diameter - cup_inner_bottom_diameter)
    / (2 * cup_inner_height);
water_volume = water_volume_ml * 1000;

function cup_radius(h) = cup_bottom_radius + cup_taper * h;

function cup_volume(h) =
    PI * h / 3
    * (
        pow(cup_bottom_radius, 2)
        + cup_bottom_radius * cup_radius(h)
        + pow(cup_radius(h), 2)
    );

function fill_height(volume, low, high, iterations = 50) =
    iterations == 0
    ? (low + high) / 2
    : let(mid = (low + high) / 2)
        cup_volume(mid) < volume
        ? fill_height(volume, mid, high, iterations - 1)
        : fill_height(volume, low, mid, iterations - 1);

water_depth = fill_height(water_volume, 0, cup_inner_height);
focus_above_support =
    cup_internal_floor_above_support + water_depth / 2;
focus_z = floor_thickness + focus_above_support;
water_surface_z =
    floor_thickness + cup_internal_floor_above_support + water_depth;

floor_radius = flat_floor_diameter / 2;
lining_thickness =
    reflective_film_thickness + additional_adhesive_thickness;

box_inner_width = box_outer_width - 2 * box_wall_thickness;
box_fit_radius = box_inner_width / 2 - box_bowl_clearance;
lined_rim_height = floor_thickness + mirror_depth_above_support;
nominal_source_above_table =
    bulb_bottom_above_table + filament_above_bulb_bottom;
rim_limited_seat_z =
    lined_rim_height + wrap_clearance_above_mirror
    - wrap_lining_skirt_height - box_lid_thickness - box_rim_backing_margin;

// Equal optical path from source to the lower edge to the water focus.
function ellipse_parameters(source) =
    let(
        center = (source + focus_z) / 2,
        a = (
            sqrt(pow(floor_radius, 2) + pow(focus_above_support, 2))
            + sqrt(pow(floor_radius, 2) + pow(source - floor_thickness, 2))
        ) / 2,
        b = sqrt(pow(a, 2) - pow((source - focus_z) / 2, 2))
    )
    [a, b, center];

function aperture_radius_for_source(source) =
    let(e = ellipse_parameters(source))
    e[1] * sqrt(1 - pow((lined_rim_height - e[2]) / e[0], 2));

// Seating depends on bowl width; solve the installed source height for each box.
function box_seat_for_source(source) =
    let(
        rim_r = aperture_radius_for_source(source),
        outer_r = backing_point(
            rim_r, lining_thickness + abs_wall_thickness, source
        )[0],
        seat_r = profile_radius_at_coordinate(
            min(box_fit_radius, outer_r),
            lining_thickness + abs_wall_thickness, 0,
            floor_radius, rim_r, 45, source
        )
    )
    min(
        backing_point(
            seat_r, lining_thickness + abs_wall_thickness, source
        )[1],
        rim_limited_seat_z
    );

function installed_source_height(low, high, iterations = 40) =
    iterations == 0
    ? (low + high) / 2
    : let(
        mid = (low + high) / 2,
        required = nominal_source_above_table
            - box_outer_height + box_seat_for_source(mid)
    )
        mid < required
        ? installed_source_height(mid, high, iterations - 1)
        : installed_source_height(low, mid, iterations - 1);

source_z = installed_source_height(
    nominal_source_above_table - box_outer_height,
    nominal_source_above_table
);
source_above_support = source_z - floor_thickness;
ellipse = ellipse_parameters(source_z);
ellipse_a = ellipse[0];
ellipse_b = ellipse[1];
ellipse_center_z = ellipse[2];
ellipse_focus_offset = (source_z - focus_z) / 2;
aperture_radius = aperture_radius_for_source(source_z);
clear_aperture_diameter = 2 * aperture_radius;

function mirror_z(r, source = undef) =
    let(e = ellipse_parameters(is_undef(source) ? source_z : source))
    e[2] - e[0] * sqrt(1 - pow(r / e[1], 2));

function mirror_slope(r, source = undef) =
    let(e = ellipse_parameters(is_undef(source) ? source_z : source))
    e[0] * r / (pow(e[1], 2) * sqrt(1 - pow(r / e[1], 2)));

// Offset out of the optical cavity along the local outward/downward normal.
function backing_point(r, thickness, source = undef) =
    let(
        slope = mirror_slope(r, source),
        normal_length = sqrt(1 + pow(slope, 2))
    )
    [
        r + thickness * slope / normal_length,
        mirror_z(r, source) - thickness / normal_length
    ];

function profile_radius_at_coordinate(
    value, thickness, coordinate,
    low = floor_radius, high = undef, iterations = 45,
    source = undef
) =
    let(upper = is_undef(high) ? aperture_radius : high)
    iterations == 0
    ? (low + upper) / 2
    : let(mid = (low + upper) / 2)
        backing_point(mid, thickness, source)[coordinate] < value
        ? profile_radius_at_coordinate(
            value, thickness, coordinate, mid, upper, iterations - 1, source
        )
        : profile_radius_at_coordinate(
            value, thickness, coordinate, low, mid, iterations - 1, source
        );

profile_steps =
    ceil((aperture_radius - floor_radius) / profile_step);

function profile_radius(i) =
    floor_radius
    + (aperture_radius - floor_radius) * i / profile_steps;

outer_start =
    backing_point(floor_radius, lining_thickness + abs_wall_thickness);
outer_rim =
    backing_point(aperture_radius, lining_thickness + abs_wall_thickness);
mounting_rim = backing_point(aperture_radius, lining_thickness);
printed_outer_diameter = 2 * outer_rim[0];
wrap_rim_outer_radius = outer_rim[0] + wrap_rim_extra_width;
wrap_support_height = lined_rim_height + wrap_clearance_above_mirror;
finished_wrap_height = wrap_support_height + lining_thickness;
wrap_rim_bottom = mounting_rim[1] - wrap_rim_shell_overlap;
wrap_lining_bottom_z = wrap_support_height - wrap_lining_skirt_height;
overall_print_diameter = 2 * wrap_rim_outer_radius;
assembled_height =
    max(finished_wrap_height, floor_thickness + cup_outer_height);

box_fit_seat_radius_parameter = profile_radius_at_coordinate(
    min(box_fit_radius, outer_rim[0]),
    lining_thickness + abs_wall_thickness, 0
);
box_fit_seat_z = backing_point(
    box_fit_seat_radius_parameter, lining_thickness + abs_wall_thickness
)[1];
// Preserve the seating plane and the minimum straight outer lining height.
box_seat_z = min(
    box_fit_seat_z,
    wrap_lining_bottom_z - box_lid_thickness - box_rim_backing_margin
);
box_lid_top_z = box_seat_z + box_lid_thickness;
// Overlap the lid; fill outward from the mirror backing so no support is trapped.
rim_backing_bottom_z = box_lid_top_z - box_lid_thickness / 2;
rim_backing_start_parameter = profile_radius_at_coordinate(
    rim_backing_bottom_z, lining_thickness, 1
);
rim_backing_start =
    backing_point(rim_backing_start_parameter, lining_thickness);
box_lid_hole_parameter = profile_radius_at_coordinate(
    box_lid_top_z, lining_thickness, 1
);
box_lid_hole_radius =
    backing_point(box_lid_hole_parameter, lining_thickness)[0];
box_skirt_outer_width = box_inner_width - 2 * box_skirt_clearance;
box_skirt_inner_width = box_skirt_outer_width - 2 * box_skirt_wall;
box_seat_mounting_radius = backing_point(
    profile_radius_at_coordinate(box_seat_z, lining_thickness, 1),
    lining_thickness
)[0];
collector_elevation = box_outer_height - box_seat_z;
box_assembly_height = collector_elevation + assembled_height;
overall_print_width = max(overall_print_diameter, box_outer_width);
overall_finished_width = max(
    overall_print_diameter + 2 * lining_thickness, box_outer_width
);

assert(water_volume_ml > 0
        && cup_inner_height > 0
        && cup_inner_bottom_diameter > 0
        && cup_inner_top_diameter > 0,
    "Cup dimensions and water volume must be positive.");
assert(water_volume <= cup_volume(cup_inner_height),
    "The specified water does not fit inside the cup.");
assert(cup_internal_floor_above_support > 0
        && cup_internal_floor_above_support + cup_inner_height
            <= cup_outer_height,
    "The internal cup model must fit within its external height.");
assert(maximum_cup_base_diameter > 0
        && maximum_cup_base_diameter >= cup_inner_bottom_diameter
        && flat_floor_diameter >= maximum_cup_base_diameter + 4,
    "The flat floor needs at least 2 mm radial cup-base clearance.");
assert(clear_aperture_diameter > flat_floor_diameter
        && profile_step > 0
        && mirror_depth_above_support > 0,
    "The aperture must surround the flat floor.");
assert(bulb_bottom_above_table >= 400 && bulb_bottom_above_table <= 650
        && filament_above_bulb_bottom >= 0,
    "Use a legal 400-650 mm bulb-bottom height and a nonnegative measured filament offset.");
assert(source_above_support > cup_outer_height
        && source_z > lined_rim_height
        && aperture_radius < ellipse_b
        && lined_rim_height < ellipse_center_z,
    "The source must be above the rim; the aperture must fit on the lower ellipsoid branch.");
assert(floor_thickness > 0
        && abs_wall_thickness > 0
        && reflective_film_thickness > 0
        && additional_adhesive_thickness >= 0,
    "Structural and lining thicknesses must be valid.");
assert(outer_start[1] > 0,
    "Increase the floor thickness: the offset shell extends below the base.");
assert(wrap_rim_extra_width > 0
        && wrap_clearance_above_mirror >= 0
        && wrap_rim_shell_overlap > 0
        && wrap_rim_bottom > 0,
    "The wrap rim needs positive width and overlap with the shell.");
assert(wrap_lining_skirt_height > 0
        && wrap_lining_bottom_z < wrap_rim_bottom
        && wrap_lining_bottom_z
            >= box_lid_top_z + box_rim_backing_margin - 0.0001
        && rim_backing_bottom_z > box_seat_z
        && rim_backing_bottom_z < wrap_rim_bottom,
    "The solid rim backing must overlap the lid and preserve the outer lining height.");
assert(minimum_wrap_cup_clearance >= 0
        && wrap_support_height
            >= floor_thickness + cup_outer_height
                + minimum_wrap_cup_clearance,
    "The wrap would be too close to the cup: revise aperture or cup geometry.");
assert(box_wall_thickness > 0
        && box_floor_thickness > 0
        && box_bowl_clearance > 0
        && box_rim_backing_margin > 0
        && box_lid_thickness > 0
        && box_skirt_depth > 0
        && box_skirt_wall > 0
        && box_skirt_clearance > 0,
    "Box walls, lid, skirt, and fitting clearances must be positive.");
assert(box_fit_radius > outer_start[0],
    "The box opening must accept the lower bowl with the selected clearance.");
assert(box_seat_z > box_skirt_depth
        && box_lid_top_z < mounting_rim[1],
    "The box seat and skirt must remain below the optical rim.");
assert(box_skirt_inner_width / 2 > box_seat_mounting_radius,
    "The locating skirt must not enter the mirror mounting cavity.");
assert(collector_elevation >= box_floor_thickness + box_bowl_clearance,
    "The bowl bottom must clear the inside floor of the box.");
assert(assembly_finish_allowance >= 0
        && overall_finished_width + 2 * assembly_finish_allowance
            <= assembly_dimension_target
        && assembled_height + 2 * assembly_finish_allowance
            <= assembly_dimension_target
        && box_assembly_height + 2 * assembly_finish_allowance
            <= assembly_dimension_target
        && assembly_dimension_target <= 300,
    "The lined collector, box, cup, and finish allowance must fit inside the assembly target; do not scale the reflector to fit.");
assert(abs(mirror_z(floor_radius) - floor_thickness) < 0.0001
        && abs(ellipse_center_z - ellipse_focus_offset - focus_z) < 0.0001
        && abs(mirror_z(aperture_radius) - lined_rim_height) < 0.0001
        && abs(collector_elevation + source_z - nominal_source_above_table)
            < 0.0001,
    "The mirror must preserve the water focus, requested depth, and installed source height.");

module collector() {
    rotate_extrude(convexity = 10)
        polygon(concat(
            [[0, 0], [0, floor_thickness], [floor_radius, floor_thickness]],
            [
                for (i = [0 : profile_steps])
                    backing_point(profile_radius(i), lining_thickness)
            ],
            [
                for (i = [profile_steps : -1 : 0])
                    backing_point(
                        profile_radius(i),
                        lining_thickness + abs_wall_thickness
                    )
            ],
            [[outer_start[0], 0]]
        ));
}

module box_seating_lid() {
    difference() {
        translate([
            -box_outer_width / 2,
            -box_outer_width / 2,
            box_seat_z
        ])
            cube([box_outer_width, box_outer_width, box_lid_thickness]);
        translate([0, 0, box_seat_z - 1])
            cylinder(h = box_lid_thickness + 2, r = box_lid_hole_radius);
    }

    difference() {
        translate([
            -box_skirt_outer_width / 2,
            -box_skirt_outer_width / 2,
            box_seat_z - box_skirt_depth
        ])
            cube([
                box_skirt_outer_width,
                box_skirt_outer_width,
                box_skirt_depth + box_lid_thickness / 2
            ]);
        translate([
            -box_skirt_inner_width / 2,
            -box_skirt_inner_width / 2,
            box_seat_z - box_skirt_depth - 1
        ])
            cube([
                box_skirt_inner_width,
                box_skirt_inner_width,
                box_skirt_depth + box_lid_thickness / 2 + 2
            ]);
    }
}

union() {
    collector();
    box_seating_lid();

    difference() {
        translate([0, 0, wrap_rim_bottom])
            cylinder(
                h = wrap_support_height - wrap_rim_bottom,
                r = wrap_rim_outer_radius
            );
        translate([0, 0, wrap_rim_bottom - 1])
            cylinder(
                h = wrap_support_height - wrap_rim_bottom + 2,
                r = aperture_radius
            );
    }

    rotate_extrude(convexity = 10)
        polygon(concat(
            [
                [wrap_rim_outer_radius, rim_backing_bottom_z],
                [wrap_rim_outer_radius, mounting_rim[1]]
            ],
            [
                for (i = [profile_steps : -1 : 0])
                    let(p = backing_point(profile_radius(i), lining_thickness))
                        if (p[1] > rim_backing_bottom_z) p
            ],
            [[rim_backing_start[0], rim_backing_bottom_z]]
        ));
}

if ($preview && show_box_preview)
    %color([1, 0.6, 0.7])
        translate([
            -box_outer_width / 2,
            -box_outer_width / 2,
            box_seat_z - box_outer_height
        ])
            difference() {
                cube([box_outer_width, box_outer_width, box_outer_height]);
                translate([
                    box_wall_thickness,
                    box_wall_thickness,
                    box_floor_thickness
                ])
                    cube([
                        box_inner_width,
                        box_inner_width,
                        box_outer_height
                    ]);
            }

if ($preview) {
    %color([0.75, 0.85, 1])
        rotate_extrude(convexity = 10)
            polygon(concat(
                [
                    for (i = [0 : profile_steps])
                        [profile_radius(i), mirror_z(profile_radius(i))]
                ],
                [
                    for (i = [profile_steps : -1 : 0])
                        backing_point(profile_radius(i), lining_thickness)
                ]
            ));

    %color([0.2, 0.6, 1])
        translate([0, 0, floor_thickness + cup_internal_floor_above_support])
            cylinder(
                h = water_depth,
                d1 = cup_inner_bottom_diameter,
                d2 = 2 * cup_radius(water_depth)
            );

    %color([1, 0.2, 0.2])
        translate([0, 0, focus_z])
            sphere(d = 4, $fn = 36);

    %color([1, 0.7, 0.1])
        translate([0, 0, source_z])
            sphere(d = 6, $fn = 36);
}

echo(str("Assumed cup internal diameters / height: ",
    cup_inner_bottom_diameter, " / ", cup_inner_top_diameter,
    " / ", cup_inner_height, " mm"));
echo(str("Water depth above internal cup bottom: ", water_depth, " mm"));
echo(str("Water surface above collector bottom: ", water_surface_z, " mm"));
echo(str("Nominal focus above cup support: ", focus_above_support, " mm"));
echo(str("Nominal focus above collector bottom: ", focus_z, " mm"));
echo("Optical profile: finite-source ellipsoid (historical parabolic filename)");
echo(str("Bulb bottom above Testing Surface / assumed filament offset: ",
    bulb_bottom_above_table, " / ", filament_above_bulb_bottom, " mm"));
echo(str("Effective source above cup support / collector bottom: ",
    source_above_support, " / ", source_z, " mm"));
echo(str("Effective source above Testing Surface with modeled box: ",
    collector_elevation + source_z, " mm; not bulb-bottom height"));
echo(str("Ellipsoid semi-major / semi-minor axes: ",
    ellipse_a, " / ", ellipse_b, " mm"));
echo(str("Installed clear aperture: ", clear_aperture_diameter, " mm"));
echo(str("Mirror / extra adhesive thickness: ",
    reflective_film_thickness, " / ", additional_adhesive_thickness, " mm"));
echo(str("Shell outer diameter without wrap rim: ",
    printed_outer_diameter, " mm"));
echo(str("Printed outer diameter with wrap rim: ",
    overall_print_diameter, " mm"));
echo(str("Printed height / wrap support: ", wrap_support_height, " mm"));
echo(str("Flat wrap bonding width: ",
    wrap_rim_outer_radius - aperture_radius, " mm"));
echo(str("Smooth outer rim height to lid: ",
    wrap_support_height - box_lid_top_z, " mm"));
echo(str("Minimum outer Mylar lining height: ",
    wrap_lining_skirt_height, " mm"));
echo("Upper rim backing: solid to square lid; no enclosed support gap");
echo("Rubber-band groove and retaining lip: none");
echo(str("Installed cover plane with rim Mylar / bedding: ",
    finished_wrap_height, " mm"));
echo(str("Wrap clearance above assumed cup top: ",
    finished_wrap_height - floor_thickness - cup_outer_height, " mm"));
echo(str("Installed mirror rim height: ", lined_rim_height, " mm"));
echo(str("Mirror depth above unchanged cup support: ",
    mirror_depth_above_support, " mm"));
echo(str("Flat cup support diameter / height: ",
    flat_floor_diameter, " / ", floor_thickness, " mm"));
echo(str("Box outside width / wall thickness: ",
    box_outer_width, " / ", box_wall_thickness, " mm"));
echo(str("Box clear inside width: ", box_inner_width, " mm"));
echo(str("Box seating plane above collector bottom: ", box_seat_z, " mm"));
echo(str("Wrap plane above box top: ",
    finished_wrap_height - box_seat_z, " mm"));
echo(str("Locating skirt outside width / depth: ",
    box_skirt_outer_width, " / ", box_skirt_depth, " mm"));
echo(str("Overall printed width with square lid: ",
    overall_print_width, " mm"));
echo(str("Finished width / assembly target / extra allowance per face: ",
    overall_finished_width, " / ", assembly_dimension_target,
    " / ", assembly_finish_allowance, " mm"));
echo(str("Assumed box outside height / complete assembly height: ",
    box_outer_height, " / ", box_assembly_height, " mm"));
