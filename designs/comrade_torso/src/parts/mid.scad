// Clipping the free corners of the cavity leaves continuous material connecting
// the pilot bores to both slopes. The square Pi envelope is cleared separately.
module clipped_rectangle(size,clip) {
    a=size.x/2; b=size.y/2;
    assert(clip<min(a,b));
    polygon([[a-clip,b],[-a+clip,b],[-a,b-clip],[-a,-b+clip],
             [-a+clip,-b],[a-clip,-b],[a,-b+clip],[a,b-clip]]);
}
module mid() {
    cavity_bottom=bottom-[16,20];
    cavity_rim=rim-[2,2]*gauge;
    corner=34;
    pilot_floor=split_z-joint_depth;
    inner_distance=(corner-(cavity_rim.x-joint_pitch.x)/2-(cavity_rim.y-joint_pitch.y)/2)/sqrt(2);
    assert(inner_distance-1.5>=minimum_wall_thickness);
    assert((bottom.x+2*(pilot_floor-seat)*tan(end_angle)-joint_pitch.x)/2-1.5>=minimum_wall_thickness);
    assert((bottom.y+2*(pilot_floor-seat)*tan(side_angle)-joint_pitch.y)/2-1.5>=minimum_wall_thickness);
    nut_plane=split_z-mid_grip;
    if (through_joint) {
        assert(mid_grip>=minimum_wall_thickness && nut_plane>=seat);
        assert(nut_access_d>=9+1 && inner_distance-nut_access_d/2>=minimum_wall_thickness);
        for (axis=[0,1]) {
            slope=axis==0 ? tan(end_angle) : tan(side_angle);
            margin=(bottom[axis]+2*(nut_plane-seat)*slope-joint_pitch[axis])/2;
            assert(margin-nut_access_d/2>=minimum_wall_thickness);
        }
    }
    seat_clip=25;
    assert((seat_clip-(pi_fit.x-pi_pitch.x)/2-(pi_fit.y-pi_pitch.y)/2)/sqrt(2)-1.7>=minimum_wall_thickness);
    difference() {
        shell_outline();
        // Retain four connected triangular seats for the Pi screw heads.
        translate([0,0,-eps]) linear_extrude(height=seat+2*eps)
            clipped_rectangle(pi_fit,seat_clip);
        slab(pi_fit,seat,split_z);
        hull() {
            translate([0,0,seat]) linear_extrude(height=eps)
                clipped_rectangle(cavity_bottom,corner);
            translate([0,0,flare_top]) linear_extrude(height=eps)
                clipped_rectangle(cavity_rim,corner);
        }
        translate([0,0,flare_top]) linear_extrude(height=rim_height+eps)
            clipped_rectangle(cavity_rim,corner);
        if (flush_routing) for (face=directions) {
            inner_face=(face[0]%180==0 ? cavity_rim.x : cavity_rim.y)/2;
            assert(gauge-engraving>=minimum_wall_thickness && rim_height>=7);
            on_face(face[0],inner_face+(engraving-eps)/2,engraving+eps)
                translate([0,flare_top+rim_height/2]) mirror([1,0])
                    direction_text(face[1],3.5);
        }
        pattern(pi_pitch) translate([0,0,-eps]) cylinder(d=3.4,h=seat+2*eps);
        pattern(joint_pitch) {
            if (through_joint) {
                translate([0,0,-eps]) cylinder(d=joint_shank_d,h=split_z+2*eps);
                // Enter from the exterior underside; stop on a horizontal nut seat.
                translate([0,0,-eps]) cylinder(d=nut_access_d,h=nut_plane+eps);
            } else translate([0,0,pilot_floor]) cylinder(d=joint_pilot,h=joint_depth+eps);
        }
    }
}
