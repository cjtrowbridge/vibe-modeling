// One continuous plate supported across the four upper strap slots.
// Lower slots stabilize the plate. No attached webs or structural joins.
module solarpunk_intelligence_hub() {
    eps = 0.02;
    $fn = 64;
    assert(max(board_w,board_h,plate_t)<=maximum_print_dimension);
    assert(minimum_structural_overlap>=minimum_wall_thickness);
    assert(velcro_n>=2 && min(board_h,board_w)>0);
    assert(pocket_d>m3_d && pocket_depth>=3.5 && pocket_d>=7);
    assert(channel_w>=6 && channel_depth>=2 && channel_w<tie_d);
    assert(plate_t-max(pocket_depth,channel_depth)>=minimum_wall_thickness);
    for(group=[cuts,bodies],i=[0:len(group)-1]) {
        assert(rim(group[i])>=minimum_wall_thickness,str("Rim ",group[i]));
        if(i>0) for(j=[0:i-1])
            assert(clearance(group[i],group[j])>=minimum_wall_thickness,
                   str("Clearance ",group[i]," vs ",group[j]));
    }
    difference() {
        cube([board_w,board_h,plate_t]);
        for(p=mounts) translate([p.x,p.y,-eps]) {
            cylinder(d=m3_d,h=plate_t+2*eps);
            cylinder(d=pocket_d,h=pocket_depth+eps);
        }
        for(p=slots)
            translate([p.x-velcro_slot_w/2,p.y-velcro_slot_h/2,-eps])
                cube([velcro_slot_w,velcro_slot_h,plate_t+2*eps]);
        for(p=ties) translate([p.x,p.y,-eps]) cylinder(d=tie_d,h=plate_t+2*eps);
        for(x=tie_x) translate([x-channel_w/2,bread_y-tie_offset,-eps])
            cube([channel_w,2*tie_offset,channel_depth+eps]);
    }
}
