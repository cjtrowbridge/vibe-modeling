// Centered XY datum; +X rear, +Y right, installed Z measured from mid bottom.
flare_rise=40; end_angle=22.5; side_angle=45; rim_height=7;
gauge=7; stack_clearance=120;
minimum_wall_thickness=3;
minimum_structural_overlap=3;
seat=7; plate=[111,79,7]; bottom=[125,107];
rim=bottom+[2*flare_rise*tan(end_angle),2*flare_rise*tan(side_angle)];
flare_top=seat+flare_rise;
split_z=flare_top+rim_height;
upper_h=seat+plate.z+stack_clearance-split_z;
passage=[115,85];
eps=0.02;
$fn=48;
module slab(size,z,h) {
    translate([0,0,z]) linear_extrude(height=h) square(size,center=true);
}
// One lofted blank, with no construction seams at the slope transitions.
module shell_outline() {
    levels=[[bottom,0],[bottom,seat],[rim,flare_top],[rim,split_z]];
    points=[for (level=levels,corner=[[-1,-1],[1,-1],[1,1],[-1,1]])
        [corner.x*level[0].x/2,corner.y*level[0].y/2,level[1]]];
    sides=[for(k=[0:2],j=[0:3])
        [4*k+j,4*(k+1)+j,4*(k+1)+(j+1)%4,4*k+(j+1)%4]];
    polyhedron(points=points,faces=concat([[0,1,2,3]],sides,[[15,14,13,12]]),convexity=10);
}

// Two independently serviceable fastener families, all coordinates centered.
pi_pitch=[97,65];
joint_pitch=[126,148];
joint_pilot=2.5; joint_depth=13; joint_head=6.5; joint_recess=3.2;
bay=[143,27]; pack=[140,25,47]; wire_station=120;
pi_fit=[112,80]; lcd_extension=20; lcd_width=118;
assert(minimum_structural_overlap>=minimum_wall_thickness && gauge>=7);
assert(rim.x-2*gauge>=bay.x && passage.x>=plate.x+4 && passage.y>=plate.y+4);
assert(gauge-joint_recess>=minimum_wall_thickness && joint_depth>12-(gauge-joint_recess));
module pattern(pitch) {
    for (x=[-1,1],y=[-1,1]) translate([x*pitch.x/2,y*pitch.y/2,0]) children();
}
module rounded_slot_2d(width,height) {
    hull() for (sign=[-1,1]) translate([sign*(width-height)/2,0]) circle(d=height);
}
// Child is a 2D shape in horizontal face distance and vertical height.
// Local extrusion is normal to the face, centered at its mid-plane.
module on_face(angle,depth,thickness) {
    rotate([0,0,angle]) translate([depth,0,0])
        multmatrix([[0,0,1,0],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
            linear_extrude(height=thickness,center=true) children();
}

// Rev_0002 replaces the display nose and the tapped half of the rim joint.
modular_front=false;
through_joint=false;
joint_shank_d=3.4;
nut_access_d=11;
mid_grip=13;

flush_routing=false;
engraving=0.7;
// Front/back are the short edges of the Pi plate, in the installed frame.
directions=[[180,"FRONT"],[0,"BACK"],[-90,"LEFT"],[90,"RIGHT"]];
module direction_text(label,size) {
    text(label,size=size,font="Liberation Sans:style=Bold",halign="center",valign="center");
}

low_battery_guides=false;
