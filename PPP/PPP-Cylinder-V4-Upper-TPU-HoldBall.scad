// V4 upper alternative: a bowl recessed INSIDE the original rounded head.
// Millimeters. Keep the original cylinder SCAD sources beside this file.
use <PingPongParachute-Cylinder.scad>
use <PingPongParachute-CylinderV3.scad>

/* [Export] */
part = "upper_body"; // [upper_body, tip_test]
tip_test_length = 30; // Cut the top 30 mm from the full model; do not scale.

/* [Ball seat] */
ball_diameter = 40;
ball_radial_clearance = 0.2;
seat_opening_diameter = 23; // Actual spherical opening AFTER rim rounding.
rim_rounding = 0.4;
seat_floor_thickness = 2;

/* [Cap opening assumption - measure the actual event cap] */
cap_inner_diameter = 26.2;
cap_diametral_clearance = 0.6;

/* [Mesh quality] */
angular_segments = 120;
profile_steps = 180;
$fn = angular_segments;

original_upper_height = 100;
head_diameter = 33;
head_radius = head_diameter / 2;
head_equator = original_upper_height - head_radius;
opening_radius = seat_opening_diameter / 2;
seat_radius = ball_diameter / 2 + ball_radial_clearance;

// A tangent fillet stays inside the old sphere; it adds no raised lip.
seat_edge_angle = asin(opening_radius / seat_radius);
rim_center_radius = (seat_radius + rim_rounding) * sin(seat_edge_angle);
rim_center_height = sqrt(pow(head_radius - rim_rounding, 2) -
                         rim_center_radius * rim_center_radius);
rim_center_z = head_equator + rim_center_height;
seat_center_z = rim_center_z +
    (seat_radius + rim_rounding) * cos(seat_edge_angle);
seat_bottom_z = seat_center_z - seat_radius;
inner_roof_tip = seat_bottom_z - seat_floor_thickness;
outer_end_angle = atan2(rim_center_height, rim_center_radius);
rim_end_angle = 90 + seat_edge_angle;
upper_height = rim_center_z + rim_rounding;
rim_outer_diameter = 2 * rim_center_radius * head_radius /
                     (head_radius - rim_rounding);

assert(part == "upper_body" || part == "tip_test", "Unknown HoldBall part.");
assert(tip_test_length > 0 && tip_test_length < upper_height);
assert(ball_diameter > seat_opening_diameter && ball_radial_clearance >= 0);
assert(seat_opening_diameter > 0 && rim_rounding >= 0.4);
assert(opening_radius + rim_rounding < head_radius);
assert(cap_inner_diameter + 0.000001 >=
       rim_outer_diameter + cap_diametral_clearance,
       "The assumed cap must clear the full lip, not only the bowl opening.");
assert(cap_diametral_clearance >= 0.4);
assert(seat_floor_thickness >= 1.6 && inner_roof_tip > head_equator);
assert(rim_center_height > 0 && outer_end_angle < 90 && rim_end_angle > 90);
assert(angular_segments >= 60 && angular_segments % 4 == 0 &&
       profile_steps >= 90);

function holdball_inner(z) =
    min(v3_upper_inner(z, head_radius), max(0, inner_roof_tip - z));

module holdball_upper() {
    blend_end = head_equator + head_radius * sin(-20);
    lower_levels = concat([0, 20, 24, 36, 40],
        [for (i = [1 : profile_steps])
            40 + (blend_end - 40) * i / profile_steps],
        [for (i = [1 : 20])
            head_equator + head_radius * sin(-20 + i)]);
    inner_levels = concat([0, 20, 24, 36, 40],
        [for (i = [1 : profile_steps - 1])
            40 + (inner_roof_tip - 40) * i / profile_steps],
        [inner_roof_tip]);
    rotate_extrude(convexity = 10)
        polygon(concat(
            [for (z = lower_levels) [v3_upper_radius(z, head_radius), z]],
            [for (i = [1 : 60])
                let(a = outer_end_angle * i / 60)
                [head_radius * cos(a), head_equator + head_radius * sin(a)]],
            [for (a = concat(
                [for (i = [1 : 12])
                    outer_end_angle + (90 - outer_end_angle) * i / 12],
                [for (i = [1 : 12])
                    90 + (rim_end_angle - 90) * i / 12]))
                [rim_center_radius + rim_rounding * cos(a),
                 rim_center_z + rim_rounding * sin(a)]],
            [for (i = [1 : 90])
                let(a = seat_edge_angle * (1 - i / 90))
                [seat_radius * sin(a), seat_center_z - seat_radius * cos(a)]],
            [[0, inner_roof_tip]],
            // Close the internal roof below the bowl with a support-free cone.
            [for (i = [len(inner_levels) - 2 : -1 : 0])
                let(z = inner_levels[i]) [holdball_inner(z), z]]));
}

if (part == "tip_test")
    translate([0, 0, -(upper_height - tip_test_length)])
        intersection() {
            holdball_upper();
            translate([-head_radius - 1, -head_radius - 1,
                       upper_height - tip_test_length])
                cube([head_diameter + 2, head_diameter + 2,
                      tip_test_length + 1]);
        }
else holdball_upper();

echo(str("HoldBall: recessed height ", upper_height,
         " mm (original ", original_upper_height,
         "); maximum OD ", head_diameter,
         " mm; socket ID 11.60 mm / engagement 20 mm unchanged."));
echo(str("Seat: opening OD ", seat_opening_diameter,
         " mm after rounding; sphere R ", seat_radius,
         " mm; depth from lip crest ",
         upper_height - seat_bottom_z, " mm; axial floor ",
         seat_floor_thickness, " mm."));
echo(str("Rounded rim outside diameter ", rim_outer_diameter,
         " mm; cap opening assumption ONLY: ID >= ", cap_inner_diameter,
         " mm. Cap depth/threads and the unchanged 33 mm shoulder require ",
         "a physical test; this is not a compliance certification."));
if (part == "tip_test")
    echo(str("Tip test: exact top ", tip_test_length,
             " mm, cut face on Z=0; identical ball seat and head exterior."));
