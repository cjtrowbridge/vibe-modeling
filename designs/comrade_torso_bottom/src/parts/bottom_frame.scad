// All four rails are cut from one solid perimeter.
module torso_bottom_frame() {
    span = [plate_x(), plate_y()] + [2, 2] * plate_overhang;
    origin = [-1, -1] * (plate_extension + plate_overhang);
    opening = span - [2, 2] * rail_width;
    bore_inset = plate_overhang + outer_hole_inset;
    bore_radius = m3_clearance_d / 2;
    grip = frame_height + plate_thickness - counterbore_depth;

    assert(part_id == 0 && min(opening) > 0 && frame_height >= 7);
    assert(minimum_structural_overlap >= minimum_wall_thickness);
    assert(rail_width >= minimum_structural_overlap);
    assert(minimum_internal_edge_width >= minimum_wall_thickness);
    assert(bore_inset - bore_radius >= 7);
    assert(rail_width - bore_inset - bore_radius >= 7);
    assert(min(span) - 2 * bore_inset - m3_clearance_d >= minimum_internal_edge_width);
    assert(min(bore_inset, rail_width - bore_inset)
        >= max(nut_across_flats / sqrt(3), socket_od / 2));
    assert(screw_length >= grip + nut_thickness);
    linear_extrude(height = frame_height)
        difference() {
            translate(origin) square(span);
            translate(origin + [1, 1] * rail_width) square(opening);
            for (p = outer_mount_points())
                translate(p) circle(d = m3_clearance_d, $fn = 48);
        }
}
