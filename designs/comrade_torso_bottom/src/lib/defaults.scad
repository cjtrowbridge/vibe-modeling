// The mating dimensions and XY datum come from the Comrade rev_0001 core.
include <../../../comrade/src/lib/defaults.scad>
include <../../../comrade/src/parts/core_base.scad>

plate_overhang = 7;  // Distance from plate edge to frame exterior.
rail_width = 23;
frame_height = 7;
nut_across_flats = 5.5;
nut_thickness = 2.4;
socket_od = 9;
screw_length = 16;

flared = false;
stack_clearance = 120;
rise_fraction = 1/3;
wall_gauge = 7;
plate_side_clearance = 0.5;
uprights = false;
front_lcd = false;
