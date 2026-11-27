// Dimensions in mm. Export orientation: loop on its side, not upright.
part = "loop"; // "loop", "joiner", or "straight".
loop_diameter = 150; // Diameter at the center of the running surface.
track_width = 48;
floor_thickness = 2.4;
rail_height = 3;
rail_width = 1.8;
rail_slope = 3;
straight_length = 110;
lane_clearance = 6;
loop_segments = 360;
extension_length = 120;
joiner_length = 36; // 18 mm engagement on each rail end.
joiner_clearance = 0.2; // Per-side sliding clearance; adjust after a test fit.
joiner_wall = 2;
joiner_lip = 1.2;

radius = loop_diameter / 2;
lane_offset = track_width + lane_clearance;
half_width = track_width / 2;
floor_half_width = half_width - rail_width - rail_slope;

assert(loop_diameter > 2 * rail_height);
assert(floor_thickness > 0 && rail_height > 0 && rail_width > 0);
assert(rail_slope >= 0 && floor_half_width > 0);
assert(straight_length >= radius + floor_thickness);
assert(lane_clearance > 0);
assert(loop_segments >= 120 && loop_segments == floor(loop_segments));
assert(part == "loop" || part == "joiner" || part == "straight");
assert(extension_length > 0 && joiner_length > 0);
assert(joiner_clearance >= 0 && joiner_wall > 0);
assert(joiner_lip > joiner_clearance && joiner_lip < rail_width);

// Profile coordinates: [across track, radially outward from running surface].
profile = [
    [-half_width, floor_thickness],
    [ half_width, floor_thickness],
    [ half_width, -rail_height],
    [ half_width - rail_width, -rail_height],
    [ floor_half_width, 0],
    [-floor_half_width, 0],
    [-half_width + rail_width, -rail_height],
    [-half_width, -rail_height]
];

// Smooth sideways displacement separates entry and exit without a crossing.
// Its derivative is zero at both ends, making the straight joins tangent.
function sideways(a) = lane_offset * (a / 360 - sin(a) / (2 * PI));
function loop_section(a) = [
    [radius * sin(a), -radius * cos(a), half_width + sideways(a)],
    [sin(a), -cos(a), 0]
];

sections = concat(
    [[[-straight_length, -radius, half_width], [0, -1, 0]]],
    [for (i = [0 : loop_segments]) loop_section(360 * i / loop_segments)],
    [[[straight_length, -radius, half_width + lane_offset], [0, -1, 0]]]
);

function section_vertex(section, p) =
    section[0] + section[1] * p[1] + [0, 0, p[0]];

module sweep_track(track_sections) {
    vertices_per_section = len(profile);
    section_count = len(track_sections);
    points = [
        for (section = track_sections)
            for (p = profile) section_vertex(section, p)
    ];

    // Explicit triangles handle the non-planar faces of the sideways sweep.
    side_faces = [
        for (i = [0 : section_count - 2])
            for (j = [0 : vertices_per_section - 1])
                let(
                    k = (j + 1) % vertices_per_section,
                    a = i * vertices_per_section + j,
                    b = i * vertices_per_section + k,
                    c = (i + 1) * vertices_per_section + j,
                    d = (i + 1) * vertices_per_section + k
                )
                each [[a, b, d], [a, d, c]]
    ];

    faces = concat(
        [[for (j = [vertices_per_section - 1 : -1 : 0]) j]],
        side_faces,
        [[for (j = [0 : vertices_per_section - 1])
            (section_count - 1) * vertices_per_section + j]]
    );
    polyhedron(points = points, faces = faces, convexity = 12);
}

module loop_track() {
    translate([straight_length, radius + floor_thickness, 0])
        sweep_track(sections);
}

module straight_track() {
    // The straight rail prints floor-down, with its guide rails facing up.
    translate([0, track_width, 0])
        rotate([90, 0, 0])
            sweep_track([
                [[0, floor_thickness, half_width], [0, -1, 0]],
                [[extension_length, floor_thickness, half_width], [0, -1, 0]]
            ]);
}

module rail_joiner() {
    socket_width = track_width + 2 * joiner_clearance;
    socket_height = floor_thickness + rail_height + joiner_clearance;
    outer_width = socket_width + 2 * joiner_wall;
    roof = joiner_wall + socket_height;

    // The sleeve slides over the outside edges, leaving the car lane open.
    // Chamfered lips print without supports and capture the raised rail edges.
    cross_section = [
        [0, 0],
        [outer_width, 0],
        [outer_width, roof + joiner_wall],
        [outer_width - joiner_wall - joiner_lip, roof + joiner_wall],
        [outer_width - joiner_wall - joiner_lip, roof + joiner_lip],
        [outer_width - joiner_wall, roof],
        [outer_width - joiner_wall, joiner_wall],
        [joiner_wall, joiner_wall],
        [joiner_wall, roof],
        [joiner_wall + joiner_lip, roof + joiner_lip],
        [joiner_wall + joiner_lip, roof + joiner_wall],
        [0, roof + joiner_wall]
    ];
    rotate([90, 0, 90])
        linear_extrude(height = joiner_length)
            polygon(cross_section);
}

echo(part = part,
     running_surface_diameter_mm = loop_diameter,
     track_width_mm = track_width,
     clear_flat_track_width_mm = 2 * floor_half_width);

color([0.2, 0.8, 0.3]) {
    if (part == "loop") loop_track();
    else if (part == "joiner") rail_joiner();
    else straight_track();
}
