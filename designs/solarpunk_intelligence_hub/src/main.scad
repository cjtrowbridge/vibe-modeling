// Keep the original config dispatch independent of the flush-mount layout.
module previous_hub() {
    include <legacy/defaults.scad>
    include <legacy/solarpunk_intelligence_hub.scad>
    include <legacy/backplane_blockout_mockup.scad>
    if (part_id == 1) solarpunk_intelligence_hub();
    else if (part_id == 2) backplane_blockout_mockup();
    else assert(false);
}

include <lib/defaults.scad>
include <parts/solarpunk_intelligence_hub.scad>
include <parts/backplane_blockout_mockup.scad>

part_id = 1;
assembly_view_id = 0;
show_proxies = false;
if (!is_undef(relay_w)) previous_hub();
else if (part_id == 1)
    // Turn over about Y for printing. Component face on bed, recesses up.
    translate([board_w,0,plate_t]) rotate([0,180,0]) solarpunk_intelligence_hub();
else if (part_id == 2) backplane_blockout_mockup();
else if (part_id == 90) {
    if (show_proxies) backplane_blockout_mockup();
    else if (assembly_view_id == 1)
        intersection() {
            solarpunk_intelligence_hub();
            translate([0,cam_y-cam_span_nat_y/2,0]) cube([board_w,2,plate_t]);
        }
    else solarpunk_intelligence_hub();
} else assert(false, str("Unknown part ",part_id));
