include <dimensions.scad>
include <parts/mid.scad>
include <parts/upper.scad>
part_id=90;
assembly_view_id=0;
module installed() {
    if (assembly_view_id!=2) color("LightSlateGray") mid();
    if (assembly_view_id!=1)
        translate([0,0,split_z+(assembly_view_id==3 ? 24 : 0)]) color("Wheat") upper();
}
if (part_id==1) translate([0,0,split_z]) rotate([180,0,0]) mid();
else if (part_id==2) upper();
else if (part_id==90) {
    if (assembly_view_id==4)
        intersection() { installed(); translate([-200,-200,-1]) cube([264,400,250]); }
    else installed();
} else assert(false,"Unknown printable or assembly dispatch");
