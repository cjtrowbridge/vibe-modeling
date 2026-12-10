include <lib/defaults.scad>
include <parts/bottom_frame.scad>

assert(part_id == 0, "Only the torso bottom frame is printable.");
torso_bottom_frame();

include <parts/flared_walls.scad>
if (flared) flared_walls();

include <parts/upright_walls.scad>
include <parts/front_lcd.scad>
if (uprights) {
    assert(flared, "Uprights require the flared base.");
    if (front_lcd) front_lcd_mount() upright_walls();
    else upright_walls();
}
