// Coordinates are centered on the torso; +X is rear. Each window and its
// screw axes share the same inset datum as the bottom frame interface.
module upright_walls() {
    rise = stack_clearance * rise_fraction;
    span = [plate_x(), plate_y()] + [2, 2] * (plate_overhang + rise);
    rim_z = frame_height + rise;
    plate_top_z = frame_height + plate_thickness;
    height = plate_top_z + stack_clearance - rim_z;
    bore_inset = plate_overhang + outer_hole_inset;
    r = m3_clearance_d/2;
    overlap = minimum_structural_overlap;
    eps = 0.02;
    assert(height > 2 * rail_width && min(span) > 2 * rail_width);
    assert(rail_width - bore_inset - r >= 7 && bore_inset - r >= 7);
    assert(wall_gauge - overlap >= minimum_wall_thickness);
    assert(bore_inset - socket_od/2 > wall_gauge);
    assert(height - 2*bore_inset - m3_clearance_d >= minimum_internal_edge_width);
    translate([inner_mount_spacing_x/2, inner_mount_spacing_y/2, rim_z])
        difference() {
            union() {
                // Clip the embedded foot to the existing slope for a flush seam.
                translate([0, 0, -overlap])
                    flaring_solid(span - [2, 2]*overlap, overlap);
                linear_extrude(height = height) square(span, center = true);
            }
            translate([0, 0, -overlap-eps])
                linear_extrude(height = height + overlap + 2*eps)
                    square(span - [2, 2]*wall_gauge, center = true);
            for (az = [0, 90, -90])
                rotate([0, 0, az]) {
                    depth = az == 0 ? span.x : span.y;
                    width = az == 0 ? span.y : span.x;
                    face_x = (depth-wall_gauge)/2;
                    translate([face_x, 0, height/2])
                        cube([wall_gauge+2*eps, width-2*rail_width, height-2*rail_width], center=true);
                    for (side = [-1,1], z = [bore_inset, height-bore_inset])
                        translate([face_x, side*(width/2-bore_inset), z])
                            rotate([0,90,0])
                                cylinder(d=m3_clearance_d, h=wall_gauge+2*eps, center=true, $fn=48);
                }
        }
}
