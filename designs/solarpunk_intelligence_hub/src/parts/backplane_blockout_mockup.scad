// Front-view fit reference only. Heights are illustrative.
module backplane_blockout_mockup() {
    color("Silver") solarpunk_intelligence_hub();
    for(d=devices) color(d[6]) difference() {
        translate([d.x-d[2]/2,d.y-d[3]/2,plate_t]) cube([d[2],d[3],12]);
        for(sx=[-1,1],sy=[-1,1])
            translate([d.x+sx*d[4]/2,d.y+sy*d[5]/2,plate_t-1])
                cylinder(d=m3_d,h=14,$fn=64);
    }
    color("Ivory") translate([right_x-bread_w/2,bread_y-bread_h/2,plate_t])
        cube([bread_w,bread_h,10]);
}
