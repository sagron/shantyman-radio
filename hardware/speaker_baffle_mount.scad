// Angled baffle mount for a Dayton PA130-8 (5" full range): aims the driver up at seated ears and
// out to the side, from the flat baffle board behind the grille cloth.
//
// It mounts on the BACK of the baffle, so nothing comes forward into the grille cloth: the plate's
// flat face screws to the back of the board, and the driver screws to the angled face from behind
// (with its front facing forward through the mount). The board needs a hole where the sound comes
// through: print part = "template" (a 2D outline, 1:1) and cut along it. The hole is a little oval
// because the driver looks through the board at an angle.
//
// The Philco's speaker board (15.25" x 12.25") has the original speaker's 10.75" hole in the middle,
// which leaves no wood for these plates: cut a new board the same size (1/2" birch ply or MDF, the
// old one as the pattern) and mount both drivers on it, centred, speaker_spacing apart.
//
// One for each side: side = "right" and side = "left" are mirror images (as you face the radio).
// Print in PETG, plate flat on the bed, 4 perimeters, 30%+ infill. Put foam gasket tape on both
// faces so the board, mount and driver frame don't buzz or leak air.
//
// MEASURE FIRST and replace these placeholders:

// ---- Where the sound has to go (sets the angles) ----
speaker_height   = 380;   // driver centre above the floor (mm)
ear_height       = 1050;  // seated ear height (mm): ~1000-1100 on a sofa or armchair
listen_distance  = 2750;  // from the cabinet front to the listening seat (mm)
speaker_spacing  = 190;   // centre to centre of the two drivers (mm): two 170 mm plates side by
                          // side on the 15.25" x 12.25" (387 x 311 mm) board, 20 mm apart
aim              = "wide"; // "wide": out by toe_out (stereo spread off the side walls)
                           // "seat": straight at the listening seat (sharper image, narrower)
toe_out          = 12;    // degrees outward for aim = "wide" (8-15 sensible; more when the
                          // drivers are close together, as on this board)
tilt_override    = 0;     // degrees up; 0 = work it out from the heights and distance

side             = "right"; // "right" or "left", as you face the radio
part             = "mount"; // "mount"; "template" (one cutout, 1:1, export as SVG/DXF); or "board"
                           // (the whole new board with both cutouts and the screw marks)
board_w          = 387;   // the speaker board: 15.25" wide
board_h          = 311;   //   x 12.25" high
driver_y         = 0;     // drivers' centre above the board's centre (mm)

// ---- Driver (Dayton PA130-8) ----
opening_d        = 108;   // MEASURE: inside of the frame's front lip (the surround's outer edge)
                          // The driver sits behind the mount, so the sound only needs this
                          // (Dayton's 112 mm cutout is for the basket, through a flat board)
frame_d          = 132;   // across the frame
bolt_circle_d    = 122;   // MEASURE: centre to centre of opposite mounting holes
bolt_count       = 4;
bolt_angle       = 45;    // turn the hole pattern (degrees) so the terminals point where you want
insert_d         = 5.6;   // hole for an M4 heat-set insert (or 3.2 for a #6 screw straight in)
insert_depth     = 8;

// ---- Mount ----
seat_margin      = 6;     // solid ring around the frame on the angled face
min_thickness    = 11;    // thinnest point between the angled face and the baffle
plate_size       = 170;   // square plate against the baffle (two fit side by side on the board)
plate_t          = 5;
plate_screw_d    = 4.5;   // #8 wood screws into the board
plate_screw_inset = 9;    // from the plate's edge to the screw centre
tunnel_extra     = 2;     // sound tunnel this much wider than the opening
board_t          = 12.7;  // MEASURE: baffle board thickness (1/2" ply or MDF)
// Inset: a collar on the plate's front fills a ROUND hole in the board, flush with its front, with
// the angled sound tunnel inside it. The board only needs a 5-1/2" hole (hole saw or circle jig),
// the mount centres itself in it, and the sound path is smooth all the way through. Off: the
// board gets the oval hole instead (part = "template").
inset            = true;
board_hole_d     = 139.7; // the round hole in the board: 5-1/2"
collar_fit       = 0.4;   // clearance all round between the collar and the hole
flare            = true;  // widen the sound tunnel toward the front, like a short horn: a straight
                          // tube in front of the cone (up to ~55 mm deep on one side) colours the
                          // treble and narrows the spread; the flare starts past the screw inserts
flare_wall       = 2.5;   // collar wall left at the front, at its thinnest

$fn = 120;

// ---- Angles ----
tilt = tilt_override != 0 ? tilt_override : atan((ear_height - speaker_height) / listen_distance);
toe  = aim == "seat" ? -atan((speaker_spacing / 2) / listen_distance) : toe_out;  // negative = in
echo(str("Aimed ", tilt, " degrees up and ", toe, " degrees ", toe >= 0 ? "out" : "in"));

// Frame: x = to the right as you face the radio, y = up, z = forward (toward the listener). The
// board's back face is z = 0; the mount sits behind it (z < 0). This is the right-hand mount.
module aimed() { rotate([-tilt, toe, 0]) children(); }  // local +z = where the driver points
d  = [sin(toe) * cos(tilt), sin(tilt), cos(toe) * cos(tilt)];  // that direction, in the frame
seat_r = frame_d / 2 + seat_margin;
// The angled face (perpendicular to d) sits far enough back that its nearest point is min_thickness
// behind the board, and its centre is on the axis through the middle of the plate.
h0 = min_thickness + seat_r * sqrt(1 - d[2] * d[2]);
L  = h0 / d[2];
P  = -L * d;

module seat_disc() { translate(P) aimed() cylinder(r = seat_r, h = 0.01); }
module tunnel() { aimed() translate([0, 0, -400]) cylinder(d = opening_d + tunnel_extra, h = 800); }

collar_h = board_t - 0.5;  // stops just short of the board's front, so it never pokes out
module body() {
  if (inset) cylinder(d = board_hole_d - 2 * collar_fit, h = collar_h);
  hull() {
    translate([0, 0, -plate_t]) cylinder(r = seat_r, h = plate_t);
    seat_disc();
  }
  translate([-plate_size / 2, -plate_size / 2, -plate_t]) cube([plate_size, plate_size, plate_t]);
}

// Where the driver's axis comes out of the collar's front, and the flare's radius there.
exit = (collar_h / d[2]) * d;
flare_r = (board_hole_d / 2 - collar_fit) - flare_wall - sqrt(exit[0] * exit[0] + exit[1] * exit[1]);
module flare_cut() {
  if (inset && flare) hull() {
    translate(P + (insert_depth + 2) * d) aimed() cylinder(d = opening_d + tunnel_extra, h = 0.01);
    translate([exit[0], exit[1], collar_h - 0.01]) cylinder(r = flare_r, h = 1.02);
  }
}
module holes() {
  tunnel();
  flare_cut();
  // driver screws: heat-set inserts into the angled face
  translate(P) aimed()
    for (i = [0 : bolt_count - 1])
      rotate([0, 0, bolt_angle + i * 360 / bolt_count])
        translate([bolt_circle_d / 2, 0, -1]) cylinder(d = insert_d, h = insert_depth + 1, $fn = 32);
  // plate screws, countersunk from the back
  for (sx = [-1, 1], sy = [-1, 1])
    translate([sx * (plate_size / 2 - plate_screw_inset), sy * (plate_size / 2 - plate_screw_inset), 0]) {
      translate([0, 0, -plate_t - 1]) cylinder(d = plate_screw_d, h = plate_t + 2, $fn = 32);
      translate([0, 0, -plate_t - 0.01]) cylinder(d1 = plate_screw_d * 2, d2 = plate_screw_d, h = plate_screw_d / 2, $fn = 32);
    }
}

module mount() { difference() { body(); holes(); } }
wall = bolt_circle_d / 2 - insert_d / 2 - (opening_d + tunnel_extra) / 2;
if (wall < 2) echo(str("WARNING: only ", wall, " mm between the screw holes and the sound tunnel"));
// The tunnel drifts off centre through the board: at the board's front it reaches this far out.
tunnel_reach = board_t * sqrt(1 - d[2] * d[2]) / d[2] + (opening_d + tunnel_extra) / 2 / d[2];
collar_wall = (board_hole_d / 2 - collar_fit) - tunnel_reach;
if (inset) echo(str("Collar wall at its thinnest: ", collar_wall, " mm"));
if (inset && flare) echo(str("Sound opening at the board's front: ", 2 * flare_r, " mm (", opening_d + tunnel_extra, " at the driver)"));
if (inset && collar_wall < 2.5) echo("WARNING: the collar is too thin there: make board_hole_d bigger");

module handed() { if (side == "left") mirror([1, 0, 0]) children(); else children(); }

// The board's view, 1:1, as seen from the FRONT of the radio: the plate's outline and screw holes
// (for marking where it goes on the back), and the hole to cut, covering the sound path through
// the whole thickness of the board. Tracing on the back of the board? Flip the print over.
module hole2d() {
  if (inset) circle(d = board_hole_d);
  else hull() for (z = [0, board_t]) projection(cut = true) translate([0, 0, -z]) tunnel();
}
module template() {
  difference() {
    projection(cut = true) translate([0, 0, 0.5]) difference() { body(); holes(); if (inset) translate([0, 0, -0.5]) cylinder(d = board_hole_d + 1, h = 1); }
    hole2d();
  }
}

if (part == "template")
  handed() template();
else if (part == "board")
  // The new board as seen from the front: cut the outline, the two holes, and mark the screws.
  difference() {
    square([board_w, board_h], center = true);
    for (sd = [-1, 1]) translate([sd * speaker_spacing / 2, driver_y])
      if (sd < 0) mirror([1, 0, 0]) hole2d(); else hole2d();
    for (sd = [-1, 1], sx = [-1, 1], sy = [-1, 1])  // screw marks (small pilot holes)
      translate([sd * speaker_spacing / 2 + sx * (plate_size / 2 - plate_screw_inset), driver_y + sy * (plate_size / 2 - plate_screw_inset)]) circle(d = 2.5, $fn = 16);
  }
else
  // On the bed with the board face down (the collar's front, if inset: the plate then needs
  // supports under it, touching the build plate only).
  handed() translate([0, 0, inset ? collar_h : 0]) rotate([180, 0, 0]) mount();
