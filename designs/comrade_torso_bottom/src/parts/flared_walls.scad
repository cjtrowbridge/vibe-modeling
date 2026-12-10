// Centered XY section. Each side advances by exactly its rise.
module flaring_solid(base, height) {
    linear_extrude(height = height, scale = [
        1 + 2 * height / base.x, 1 + 2 * height / base.y
    ]) square(base, center = true);
}

module flared_walls() {
    base = [plate_x(), plate_y()] + [2, 2] * plate_overhang;
    rise = stack_clearance * rise_fraction;
    run_thickness = wall_gauge * sqrt(2);
    root_width = plate_overhang - plate_side_clearance;
    outer_bore_offset = plate_overhang + outer_hole_inset;
    eps = 0.02;
    inset = outer_hole_inset + m3_clearance_d / 2;  // Keep 7 mm of solid beyond the bore.
    hardware_radius = max(socket_od, counterbore_d) / 2;
    // Mounting rows are dimensioned on the exterior sloped surface.
    row_offset = (inset + wall_gauge) / sqrt(2);
    assert(rise_fraction > 0 && rise_fraction <= 1);
    assert(wall_gauge >= 7 && wall_gauge >= minimum_wall_thickness);
    assert(inset - m3_clearance_d / 2 >= minimum_internal_edge_width);
    assert(uprights || rise * sqrt(2) - 2 * (inset + wall_gauge) >= 2 * hardware_radius + minimum_wall_thickness);
    assert(frame_height >= minimum_structural_overlap && root_width >= minimum_structural_overlap);
    assert(root_width > 0 && root_width <= run_thickness && min(base) > 2 * run_thickness);
    assert(outer_bore_offset - hardware_radius >= root_width);
    assert(plate_side_clearance > 0 && min(base) - 2 * inset > 2 * hardware_radius);
    translate([inner_mount_spacing_x/2, inner_mount_spacing_y/2, 0])
        difference() {
            union() {
                // Full-height integral skirt overlaps both long and short rails.
                linear_extrude(height = frame_height)
                    difference() {
                        square(base, center = true);
                        square(base - [2, 2] * root_width, center = true);
                    }
                translate([0, 0, frame_height - minimum_structural_overlap])
                    difference() {
                        union() {
                            linear_extrude(height = minimum_structural_overlap)
                                square(base, center = true);
                            translate([0, 0, minimum_structural_overlap])
                                flaring_solid(base, rise);
                        }
                        // Trim the root to provide a straight insertion path for the plate.
                        translate([0, 0, -eps])
                            linear_extrude(height = rise + minimum_structural_overlap + 2*eps)
                                square(base - [2, 2] * root_width, center = true);
                        translate([0, 0, minimum_structural_overlap - eps])
                            flaring_solid(base - [2, 2] * (run_thickness + eps), rise + 2*eps);
                    }
            }
            // +X rear, +/-Y sides. A positive local X points outward.
            if (!uprights) for (az = [0, 90, -90])
                rotate([0, 0, az])
                    for (h = [row_offset, rise - row_offset], sign = [-1, 1]) {
                        half_depth = (az == 0 ? base.x : base.y) / 2;
                        half_width = (az == 0 ? base.y : base.x) / 2;
                        // Inset tangentially from the bottom corners so the rows
                        // form a rectangle and stay away from the diagonal seams.
                        translate([half_depth + h, sign*(half_width - inset), frame_height + h])
                            rotate([0, 135, 0])
                                cylinder(d = m3_clearance_d, h = 2*(wall_gauge+eps),
                                         center = true, $fn = 48);
                    }
        }
}
