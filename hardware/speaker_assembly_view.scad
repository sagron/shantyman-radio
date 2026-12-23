// Picture of the speaker board put together: the new board, both angled mounts and stand-in
// drivers (not a part to print). Uses the values in speaker_baffle_mount.scad.
use <speaker_baffle_mount.scad>

view = "assembly";  // "assembly", or "cutaway" (sliced through the right driver)
arrows = true;      // a red arrow along each driver's aim

// The same values as speaker_baffle_mount.scad (use<> brings its modules, not its variables).
speaker_height = 380; ear_height = 1050; listen_distance = 2750; toe_out = 12;
speaker_spacing = 190; board_w = 387; board_h = 311; board_t = 12.7; board_hole_d = 158.75;
frame_d = 132; seat_margin = 6; min_thickness = 11; load = "front"; flange_t = 5; pocket_fit = 0.75;
tilt = atan((ear_height - speaker_height) / listen_distance);
toe = toe_out;
d = [sin(toe) * cos(tilt), sin(tilt), cos(toe) * cos(tilt)];
seat_r = frame_d / 2 + seat_margin;
sn = sqrt(1 - d[2] * d[2]);
h0 = load == "front" ? -((board_t - 0.5) - flange_t * d[2] - (frame_d / 2 + pocket_fit) * sn)
                     : min_thickness + seat_r * sn;
P = -(h0 / d[2]) * d;
$fn = 90;

// Cutaway: each part is sliced on its own (and rendered) at x = cut_x, so the cut faces keep the
// part's colour. cut_x is where the right driver's centre is, in the coordinates the part is in.
module cut(cut_x) {
  if (view == "cutaway") render(convexity = 6) difference() { children(); translate([cut_x, -500, -500]) cube(1000); }
  else children();
}

module board() {
  color("BurlyWood") cut(speaker_spacing / 2) difference() {
    translate([-board_w / 2, -board_h / 2, 0]) cube([board_w, board_h, board_t]);
    for (s = [-1, 1]) translate([s * speaker_spacing / 2, 0, -1]) cylinder(d = board_hole_d, h = board_t + 2);
  }
}
// A PA130-8 stand-in: frame, cone, basket and magnet. Front loading: the frame's flange sits on the
// angled face (in front of it); back: the flange is behind the mount's angled face.
module driver_part(i) {
  translate(P) rotate([-tilt, toe, 0]) translate([0, 0, load == "front" ? flange_t : 0]) {
    if (i == 0) translate([0, 0, -5]) cylinder(d = frame_d, h = 5);
    if (i == 1) translate([0, 0, -18]) cylinder(d1 = 40, d2 = 106, h = 13);
    if (i == 2) translate([0, 0, -45]) cylinder(d1 = 60, d2 = 110, h = 27);
    if (i == 3) translate([0, 0, -68]) cylinder(d = 72, h = 23);
  }
}
driver_colours = ["DimGray", "Black", "DimGray", "Silver"];
module aim_arrow() {
  color("Red") translate(P) rotate([-tilt, toe, 0]) {
    cylinder(d = 4, h = 330);
    translate([0, 0, 330]) cylinder(d1 = 14, d2 = 0, h = 30);
  }
}
module handed(s) { if (s < 0) mirror([1, 0, 0]) children(); else children(); }
module side_assembly(s) {
  translate([s * speaker_spacing / 2, 0, 0]) {
    // only the right side is cut (at its own centre); the left is entirely on the kept side
    color("SteelBlue") cut(s > 0 ? 0 : 1000) handed(s) mount();
    for (i = [0 : 3]) color(driver_colours[i]) cut(s > 0 ? 0 : 1000) handed(s) driver_part(i);
    if (arrows) handed(s) aim_arrow();
  }
}

// Stood up as it sits in the cabinet: up is up, and the listener is in front (OpenSCAD's front view).
rotate([90, 0, 0]) { board(); for (s = [-1, 1]) side_assembly(s); }
