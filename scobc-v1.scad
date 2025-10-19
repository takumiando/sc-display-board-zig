$fn=120;

besel=5;
depth=50;
height=6;

offset_ext=besel+5;
offset_int1=besel+15;
offset_int2=offset_int1+10;

board_w=120;
board_d=180;
board_h=3;
hole_d=3.5;
hole_r=hole_d/2;

difference() {
    cube([besel*2+board_w, depth, height]);

    translate([besel, besel, height-board_h])
        cube([board_w, board_d, board_h]);

    translate([offset_ext, offset_ext, 0])
        cylinder(height, hole_r, hole_r);
    translate([board_w+besel*2-offset_ext, offset_ext, 0])
        cylinder(height, hole_r, hole_r);
    
    translate([offset_int1, offset_int1, 0])
        cylinder(height, hole_r, hole_r);
    translate([board_w+besel*2-offset_int1, offset_int1, 0])
        cylinder(height, hole_r, hole_r);
    
    translate([offset_int1, offset_int2, 0])
        cylinder(height, hole_r, hole_r);
    translate([board_w+besel*2-offset_int1, offset_int2, 0])
        cylinder(height, hole_r, hole_r);
}