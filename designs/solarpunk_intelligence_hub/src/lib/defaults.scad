edge_margin = 3.0;
velcro_gap = 3.0;
velcro_slot_w = 20.0;
velcro_slot_h = 5.0;
velcro_edge_margin = 10.0;
plate_t = 7;
m3_d = 3.2;
velcro_n = 4;
pi_w = 90.0;
pi_h = 60.0;
cam_w = 25.0;
cam_h = 25.0;
scr_w = 100.0;
scr_h = 62.0;
pi_span_nat_x = 58.0;
pi_span_nat_y = 48.0;
scr_span_nat_x = 93.0;
scr_span_nat_y = 54.0;
cam_span_nat_x = 21.0;
cam_span_nat_y = 12.0;
maximum_print_dimension = 220.0;
board_w = 169;
board_h = 194;
pocket_d = 7;
pocket_depth = 3.5;
bread_w = 100;
bread_h = 60;
tie_d = 10;
tie_gap = 3;
channel_w = 6;
channel_depth = 2;
minimum_wall_thickness = 3;
minimum_structural_overlap = 3;

// Front view, lower left origin. Camera and Pi share the same centerline.
left_x = edge_margin + pi_h/2;
right_x = board_w - edge_margin - max(scr_w,bread_w)/2;
pi_y = board_h*0.37;
cam_y = board_h*0.78;
screen_y = board_h - 16 - scr_h/2;
bread_y = 18 + tie_d + tie_gap + bread_h/2;
devices = [
    [left_x, pi_y, pi_h, pi_w, pi_span_nat_y, pi_span_nat_x, "SeaGreen"],
    [left_x, cam_y, cam_w, cam_h, cam_span_nat_x, cam_span_nat_y, "Goldenrod"],
    [right_x, screen_y, scr_w, scr_h, scr_span_nat_x, scr_span_nat_y, "SteelBlue"]
];
mounts = [for (dev=devices, sx=[-1,1], sy=[-1,1])
    [dev[0]+sx*dev[4]/2,dev[1]+sy*dev[5]/2]];
slot_x = velcro_edge_margin + velcro_slot_w/2;
slot_y = velcro_gap + velcro_slot_h/2;
slots = [for (i=[0:velcro_n-1], y=[slot_y,board_h-slot_y])
    [slot_x+i*(board_w-2*slot_x)/(velcro_n-1),y]];
tie_offset = bread_h/2 + tie_gap + tie_d/2;
tie_x = [for(s=[-1,1]) right_x + s*bread_w/4];
ties = [for (x=tie_x,s=[-1,1]) [x,bread_y+s*tie_offset]];

// Rounded rectangle envelopes [center x,y, straight half-extents x,y, radius].
// Each strap path contains both end holes and the connecting groove.
function disk(p,d) = [p.x,p.y,0,0,d/2];
function rect(p,w,h) = [p.x,p.y,w/2,h/2,0];
cuts = concat([for(p=mounts) disk(p,pocket_d)],
              [for(p=slots) rect(p,velcro_slot_w,velcro_slot_h)],
              [for(x=tie_x) rect([x,bread_y],tie_d,2*tie_offset+tie_d)]);
bodies = concat([for(d=devices) rect(d,d[2],d[3])],
                [rect([right_x,bread_y],bread_w,bread_h)],
                [for(p=ties) disk(p,tie_d)],
                [for(p=slots) rect(p,velcro_slot_w,velcro_slot_h)]);
function clearance(a,b) =
    norm([for(i=[0,1]) max(0,abs(a[i]-b[i])-a[i+2]-b[i+2])])-a[4]-b[4];
function rim(a) = min(a.x-a[2],board_w-a.x-a[2],a.y-a[3],board_h-a.y-a[3])-a[4];
