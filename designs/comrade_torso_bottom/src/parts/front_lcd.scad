// Local X points into the torso from the inside of the front panel.
// Local Y/Z zero is the viewing-area center. PCB center is offset from it.
lcd_window = [74,23];
lcd_pitch = [93,55];
lcd_view_offset = [0,0]; // viewing center minus PCB center in torso Y/Z
lcd_standoff = 10.5;
lcd_pilot_d = 1.6;
lcd_cable_depth = 20; // provisional envelope behind PCB, including backpack
lcd_preview = false;

module lcd_reference() {
    // F5-only envelope. Blue shows the viewing area, green the PCB,
    // charcoal the bezel and translucent gray the reserved connector space.
    translate([lcd_standoff+0.8, -lcd_view_offset.x, -lcd_view_offset.y])
        color("green") cube([1.6,98,60],center=true);
    translate([lcd_standoff-5,0,0]) color("#282828") cube([10,97,40],center=true);
    translate([lcd_standoff-10.01,0,0]) color("#184287") cube([0.02,77,25.2],center=true);
    translate([lcd_standoff+1.6+lcd_cable_depth/2,-lcd_view_offset.x,-lcd_view_offset.y])
        color([0.5,0.5,0.5,0.2]) cube([lcd_cable_depth,98,60],center=true);
}

module front_lcd_mount() {
    rise = stack_clearance * rise_fraction;
    rim_z = frame_height + rise;
    upright_height = frame_height + plate_thickness + stack_clearance - rim_z;
    half_depth = plate_x()/2 + plate_overhang + rise;
    half_width = plate_y()/2 + plate_overhang + rise;
    datum = [inner_mount_spacing_x/2-half_depth+wall_gauge,
             inner_mount_spacing_y/2, rim_z+upright_height/2];
    overlap = minimum_structural_overlap;
    boss_r = 4.5;
    pilot_depth = 8;
    eps = 0.02;
    assert(lcd_standoff > 10 && lcd_cable_depth >= 0);
    assert(lcd_window.x > 70.4 && lcd_window.x < 77 &&
           lcd_window.y > 20.8 && lcd_window.y < 25.2);
    assert(half_width-lcd_window.x/2 >= 7 && (upright_height-lcd_window.y)/2 >= 7);
    assert(half_width-wall_gauge > 49+abs(lcd_view_offset.x));
    assert(upright_height/2 > 30+abs(lcd_view_offset.y));
    assert(min(lcd_pitch) > 2*boss_r && lcd_pilot_d > 0);
    assert(boss_r*cos(180/64)-1 >= minimum_internal_edge_width); // after tapping M2
    assert(overlap <= wall_gauge && overlap >= minimum_wall_thickness);
    assert(lcd_standoff+wall_gauge-pilot_depth >= minimum_wall_thickness);
    assert(pilot_depth > 8-1.6 && lcd_standoff > pilot_depth);
    assert(half_depth-wall_gauge-plate_x()/2 > lcd_standoff+1.6+lcd_cable_depth);
    difference() {
        union() {
            children();
            translate(datum)
                for (y = [-1,1], z = [-1,1]) {
                    cy = y*lcd_pitch.x/2-lcd_view_offset.x;
                    cz = z*lcd_pitch.y/2-lcd_view_offset.y;
                    gap = [max(0,abs(cy)-lcd_window.x/2), max(0,abs(cz)-lcd_window.y/2)];
                    assert(norm(gap)-boss_r >= minimum_internal_edge_width);
                    assert(half_width-abs(cy)-boss_r >= 7 &&
                           upright_height/2-abs(cz)-boss_r >= 7);
                    // Flat-ended blind pilot in an integral cantilever boss.
                    translate([-overlap,cy,cz]) rotate([0,90,0])
                        difference() {
                            cylinder(r=boss_r,h=overlap+lcd_standoff,$fn=64);
                            translate([0,0,overlap+lcd_standoff-pilot_depth])
                                cylinder(d=lcd_pilot_d,h=pilot_depth+eps,$fn=40);
                        }
                }
        }
        translate(datum + [-wall_gauge/2,0,0])
            cube([wall_gauge+2*eps,lcd_window.x,lcd_window.y],center=true);
    }
    if (lcd_preview && $preview) %translate(datum) lcd_reference();
}
