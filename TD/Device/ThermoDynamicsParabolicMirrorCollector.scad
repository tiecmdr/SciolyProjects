// Dimensions describe the installed mirror front, not the unlined ABS cavity.
// The nominal focus assumes parallel axial rays; calibrate the actual lamp.

clear_aperture_diameter = 250;
flat_floor_diameter = 70;
floor_thickness = 4;
abs_wall_thickness = 2.4;
glass_tile_thickness = 0.04 * 25.4;
additional_adhesive_thickness = 0.2;
assembly_dimension_target = 296;
wrap_rim_extra_width = 4;
wrap_clearance_above_mirror = 2;
wrap_rim_shell_overlap = 2.4;
minimum_wrap_cup_clearance = 10;

// Provisional INTERNAL cup measurements; replace with the actual cup.
cup_inner_bottom_diameter = 50;
cup_inner_top_diameter = 74;
cup_inner_height = 100;
cup_internal_floor_above_support = 1;
cup_outer_height = 101.6;
maximum_cup_base_diameter = 60;
water_volume_ml = 100;

profile_step = 0.5;
$fn = 240;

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
aperture_radius = clear_aperture_diameter / 2;
lining_thickness =
    glass_tile_thickness + additional_adhesive_thickness;

// Truncate the parabola at the flat floor; its virtual vertex is below it.
focal_length =
    (
        focus_above_support
        + sqrt(pow(focus_above_support, 2) + pow(floor_radius, 2))
    ) / 2;
virtual_vertex_z =
    floor_thickness - pow(floor_radius, 2) / (4 * focal_length);

function mirror_z(r) =
    floor_thickness
    + (pow(r, 2) - pow(floor_radius, 2)) / (4 * focal_length);

function mirror_slope(r) = r / (2 * focal_length);

// Offset out of the optical cavity along the local outward/downward normal.
function backing_point(r, thickness) =
    let(
        slope = mirror_slope(r),
        normal_length = sqrt(1 + pow(slope, 2))
    )
    [
        r + thickness * slope / normal_length,
        mirror_z(r) - thickness / normal_length
    ];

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
lined_rim_height = mirror_z(aperture_radius);
printed_outer_diameter = 2 * outer_rim[0];
wrap_rim_outer_radius = outer_rim[0] + wrap_rim_extra_width;
wrap_support_height = lined_rim_height + wrap_clearance_above_mirror;
wrap_rim_bottom = mounting_rim[1] - wrap_rim_shell_overlap;
overall_print_diameter = 2 * wrap_rim_outer_radius;
assembled_height =
    max(wrap_support_height, floor_thickness + cup_outer_height);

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
        && profile_step > 0,
    "The aperture must surround the flat floor.");
assert(floor_thickness > 0
        && abs_wall_thickness > 0
        && glass_tile_thickness > 0
        && additional_adhesive_thickness >= 0,
    "Structural and lining thicknesses must be valid.");
assert(outer_start[1] > 0,
    "Increase the floor thickness: the offset shell extends below the base.");
assert(wrap_rim_extra_width > 0
        && wrap_clearance_above_mirror >= 0
        && wrap_rim_shell_overlap > 0
        && wrap_rim_bottom > 0,
    "The wrap rim needs positive width and overlap with the shell.");
assert(minimum_wrap_cup_clearance >= 0
        && wrap_support_height
            >= floor_thickness + cup_outer_height
                + minimum_wrap_cup_clearance,
    "The wrap would be too close to the cup: revise aperture or cup geometry.");
assert(overall_print_diameter <= assembly_dimension_target
        && assembled_height <= assembly_dimension_target
        && assembly_dimension_target <= 300,
    "The printed collector and cup must fit inside the event envelope.");
assert(abs(virtual_vertex_z + focal_length - focus_z) < 0.0001,
    "The nominal focus must be at the water's mid-depth.");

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

union() {
    collector();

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
}

echo(str("Assumed cup internal diameters / height: ",
    cup_inner_bottom_diameter, " / ", cup_inner_top_diameter,
    " / ", cup_inner_height, " mm"));
echo(str("Water depth above internal cup bottom: ", water_depth, " mm"));
echo(str("Water surface above collector bottom: ", water_surface_z, " mm"));
echo(str("Nominal focus above cup support: ", focus_above_support, " mm"));
echo(str("Nominal focus above collector bottom: ", focus_z, " mm"));
echo(str("Parabola focal length from virtual vertex: ", focal_length, " mm"));
echo(str("Installed clear aperture: ", clear_aperture_diameter, " mm"));
echo(str("Mirror / extra adhesive thickness: ",
    glass_tile_thickness, " / ", additional_adhesive_thickness, " mm"));
echo(str("Shell outer diameter without wrap rim: ",
    printed_outer_diameter, " mm"));
echo(str("Printed outer diameter with wrap rim: ",
    overall_print_diameter, " mm"));
echo(str("Printed height / wrap support: ", wrap_support_height, " mm"));
echo(str("Flat wrap bonding width: ",
    wrap_rim_outer_radius - aperture_radius, " mm"));
echo(str("Wrap clearance above assumed cup top: ",
    wrap_support_height - floor_thickness - cup_outer_height, " mm"));
echo(str("Installed mirror rim height: ", lined_rim_height, " mm"));
echo(str("Flat cup support diameter / height: ",
    flat_floor_diameter, " / ", floor_thickness, " mm"));
