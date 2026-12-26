// The nose is limited to the LCD width. Both outer prisms overlap by a full
// wall gauge. The rear cavity opens into the LCD nose for installation.
module outline(z,h,inset=0) {
    slab(rim-[2,2]*inset,z,h);
    nose_depth=lcd_extension+gauge;
    if (!modular_front) translate([-rim.x/2+(gauge-lcd_extension)/2+inset/2,0,0])
        slab([nose_depth-inset,lcd_width-2*inset],z,h);
}

module framed_face(width) {
    border=16; post=8;
    cell=(width-2*border-2*post)/3;
    peak=upper_h-9;
    shoulder=peak-(cell-6)/2;
    for (col=[-1,0,1])
        translate([col*(cell+post),0])
            polygon([[-cell/2,21],[cell/2,21],[cell/2,shoulder],
                     [3,peak],[-3,peak],[-cell/2,shoulder]]);
}

module lcd_boss(y,z) {
    // Slope each boss underside back to the wall to support it in print pose.
    face=-rim.x/2-lcd_extension+gauge;
    stand=10.5; radius=4.5;
    difference() {
        hull() {
            intersection() {
                translate([face-minimum_structural_overlap,y,z-stand])
                    rotate([0,90,0]) cylinder(r=radius,h=minimum_structural_overlap);
                translate([face-gauge,y-radius,0]) cube([gauge,2*radius,upper_h]);
            }
            translate([face-minimum_structural_overlap,y,z])
                rotate([0,90,0]) cylinder(r=radius,h=stand+minimum_structural_overlap);
        }
        translate([face+stand-8,y,z]) rotate([0,90,0]) cylinder(d=1.6,h=8+eps);
    }
}

module upper() {
    outer_y=rim.y/2-gauge;
    inner_y=outer_y-bay.y;
    wire_end=-bay.x/2+wire_station;
    strap_z=12;
    bed_z=15;
    overlap=minimum_structural_overlap;
    guide_start=low_battery_guides ? -wire_end : -bay.x/2-overlap;
    guide_top=bed_z+(low_battery_guides ? 10 : 35);
    if (low_battery_guides) {
        // Both pad footprints brace the guide. Leave the screw and tool path open at each end.
        tool_radius=4;
        shoulder_axis=rim.x/2-12;
        assert(wire_end>=32+10 && shoulder_axis-tool_radius>wire_end);
        assert(bay.x/2-shoulder_axis>tool_radius && 14-tool_radius>gauge);
        assert(guide_top-(strap_z+2)>=minimum_wall_thickness);
    }
    assert(inner_y-gauge-passage.y/2>=minimum_wall_thickness);
    assert(modular_front || rim.x/2+lcd_extension-gauge-10.5-1.6-20>=passage.x/2);
    assert(modular_front || lcd_width-2*gauge>=98+2*minimum_wall_thickness);
    assert(joint_pitch.x/2+joint_head/2+minimum_wall_thickness<bay.x/2);
    assert((rim.y-joint_pitch.y)/2-gauge-joint_head/2>=minimum_wall_thickness);
    assert((joint_pitch.y/2-inner_y)-joint_head/2>=minimum_wall_thickness);
    assert(wire_end>8 && strap_z-2-gauge>=minimum_wall_thickness);
    difference() {
        union() {
            difference() {
                outline(0,upper_h);
                outline(gauge,upper_h,gauge);
                slab(passage,-eps,gauge+2*eps);
            }
            for (side=[-1,1]) scale([1,side,1]) {
                translate([guide_start,inner_y-gauge,gauge-overlap])
                    cube([wire_end-guide_start,gauge,guide_top-gauge+overlap]);
                // Two solid bed pads leave the strap visible across the open floor.
                for (x=[-32,32])
                    translate([x-10,inner_y-overlap,gauge-overlap])
                        cube([20,bay.y+2*overlap,bed_z-gauge+overlap]);
                // Integrate both end stops into the existing front and rear walls.
                for (end=[-1,1]) scale([end,1,1])
                    translate([bay.x/2,inner_y,gauge-overlap])
                        cube([rim.x/2-bay.x/2,bay.y+overlap,bed_z+13-gauge+overlap]);
            }
            if (!modular_front) for (y=[-46.5,46.5],s=[-1,1]) lcd_boss(y,upper_h/2+s*27.5);
        }
        if (!modular_front) on_face(180,rim.x/2+lcd_extension-gauge/2,gauge+2*eps)
            translate([0,upper_h/2]) square([74,23],center=true);
        for (angle=modular_front ? [0,90,-90,180] : [0,90,-90]) {
            width=angle%180==0 ? rim.y : rim.x;
            depth=angle%180==0 ? rim.x : rim.y;
            // Cut through the integrated end stops as well as the nominal wall.
            on_face(angle,(depth-gauge)/2,gauge+2) framed_face(width);
            // Flush inner heads keep attached modules clear of the pouch.
            for (s=[-1,1],z=[14,upper_h-14])
                rotate([0,0,angle])
                    translate([depth/2-gauge-1,s*(width/2-12),z])
                        rotate([0,90,0]) rotate_extrude()
                            polygon([[0,0],[4.2,0],[1.7,2.5],[1.7,gauge+2],[0,gauge+2]]);
        }
        // One straight transverse threading path per bay, above the floor but
        // below the pack pads. Both wall slots have visible, reachable mouths.
        for (side=[-1,1])
            on_face(side*90,(inner_y-gauge+rim.y/2)/2,rim.y/2-inner_y+gauge+2*eps)
                translate([0,strap_z]) rounded_slot_2d(16,4);
        if (flush_routing) {
            return_depth=2.5;
            return_width=18;
            window_sill=21;
            assert(gauge-return_depth>=minimum_wall_thickness && gauge-engraving>=minimum_wall_thickness);
            for (side=[-1,1])
                on_face(side*90,(rim.y-return_depth+eps)/2,return_depth+eps)
                    translate([-return_width/2,strap_z-2])
                        square([return_width,window_sill+2-(strap_z-2)]);
            for (face=directions) {
                end_face=face[0]%180==0;
                deck_inner=(end_face ? passage.x : passage.y)/2;
                deck_outer=end_face ? rim.x/2-gauge : inner_y-gauge;
                assert(deck_outer-deck_inner>=8);
                rotate([0,0,face[0]]) translate([(deck_inner+deck_outer)/2,0,gauge-engraving])
                    rotate([0,0,90]) linear_extrude(height=engraving+eps)
                        direction_text(face[1],4);
            }
        }
        pattern(joint_pitch) {
            translate([0,0,-eps]) cylinder(d=3.4,h=gauge+2*eps);
            translate([0,0,gauge-joint_recess]) cylinder(d=joint_head,h=joint_recess+eps);
        }
    }
}
