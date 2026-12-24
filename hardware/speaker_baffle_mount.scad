// Angled baffle mount for a Dayton PA130-8 (5" full range): aims the driver up at seated ears and
// out to the side, from the flat baffle board behind the grille cloth.
//
// It mounts on the BACK of the baffle, so nothing comes forward into the grille cloth: the plate's
// flat face screws to the back of the board, and a collar on its front fills a round hole in the
// board, flush with the board's front. The driver drops in from the FRONT into an angled pocket in
// the collar: the near edge of its frame is flush with the board's front and the rest angles back,
// so its cone is as close to the front as it can be with nothing sticking out (load = "back" is the
// older layout: the driver screwed on from behind, looking through a tunnel 28-63 mm long).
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

load             = "front"; // "front": the driver sits in an angled pocket, its rim at the board's
                           // front; "back": it screws on behind the mount (a longer tunnel)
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
flange_t         = 5;     // MEASURE: thickness of the frame's flange (front lip to the back of the flange)
basket_d         = 112;   // the basket behind the flange (Dayton's cutout)
bolt_count       = 4;
bolt_angle       = 45;    // turn the hole pattern (degrees) so the terminals point where you want
fasteners        = "bolts"; // load = "front": "bolts" (through the mount, nuts behind) or "inserts"
bolt_d           = 4.5;   // clearance hole for the bolt: 4.5 for M4 or #8, 3.4 for M3, 2.4 for M2
nut_room_d       = 12;    // flat spot behind the seat for the washer and nut, room for a nut driver
seat_back        = 16;    // load = "front": solid behind the face the driver's flange sits on. At
                          // 16 its whole back face is behind the plate: thinner, the back face
                          // crosses the plate's back and leaves folded or zero-area faces there
insert_d         = 5.6;   // hole for an M4 heat-set insert (or 3.2 for a #6 screw straight in)
insert_depth     = 8;

// ---- Mount ----
seat_margin      = 6;     // solid ring around the frame on the angled face
min_thickness    = 11;    // thinnest point between the angled face and the baffle
plate_size       = 184;   // square plate against the baffle (two fit side by side on the board,
                          // 6 mm apart; it has to reach well past the 6-1/4" hole)
plate_t          = 5;
plate_screw_d    = 4.5;   // #8 wood screws into the board
plate_screw_inset = 9;    // from the plate's edge to the screw centre
tunnel_extra     = 2;     // sound tunnel this much wider than the opening
board_t          = 12.7;  // MEASURE: baffle board thickness (1/2" ply or MDF)
// Inset: a collar on the plate's front fills a ROUND hole in the board, flush with its front. The
// board only needs a round hole (hole saw or circle jig) and the mount centres itself in it. The
// front-loaded driver has to pass through the hole at its angle, which takes 6-1/4" (load = "back"
// works in 5-1/2", 139.7). Off (load = "back" only): the board gets an oval hole (part = "template").
inset            = true;
board_hole_d     = 158.75; // the round hole in the board: 6-1/4"
collar_fit       = 0.4;   // clearance all round between the collar and the hole
flare            = true;  // widen the sound tunnel toward the front, like a short horn: a straight
                          // tube in front of the cone (up to ~55 mm deep on one side) colours the
                          // treble and narrows the spread; the flare starts past the screw holes
flare_wall       = 2.5;   // load = "back": collar wall left at the front, at its thinnest
roundover        = 2.5;   // load = "front": radius rounding the opening's edge into the board's front
front_edge       = 2;     //   collar left at the very front, outside the roundover
pocket_fit       = 0.75;  // clearance all round the driver's frame in its pocket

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
// Front: the seat sits so the nearest edge of the frame's front lip is flush with the collar's front.
front = load == "front" && inset;
sn = sqrt(1 - d[2] * d[2]);  // how far the angled face leans away from the board's plane (sine)
collar_h = board_t - 0.5;  // stops just short of the board's front, so it never pokes out
h0 = front ? -(collar_h - flange_t * d[2] - (frame_d / 2 + pocket_fit) * sn)
           : min_thickness + seat_r * sn;
L  = h0 / d[2];
P  = -L * d;  // the centre of the face the driver's flange sits on
back_t = seat_back;
bolts = front && fasteners == "bolts";

module seat_disc() { translate(P) aimed() cylinder(r = seat_r, h = 0.01); }
module tunnel() { aimed() translate([0, 0, -400]) cylinder(d = opening_d + tunnel_extra, h = 800); }

collar_r = board_hole_d / 2 - collar_fit;
// The pieces overlap a little instead of meeting on shared faces: faces that land exactly on each
// other leave sliver triangles that slicers report as broken (non-manifold, self-intersecting).
module plate_disc() { translate([0, 0, -plate_t + 1.5]) cylinder(r = seat_r, h = plate_t - 2); }
module body() {
  if (inset) translate([0, 0, -1]) cylinder(r = collar_r, h = collar_h + 1);
  if (front)
    // the block behind the seat, kept inside the collar where it's in the board. It runs 0.3 mm
    // past the nut flats and 0.5 mm into the pocket, so those faces are cut, not shared.
    intersection() {
      hull() {
        plate_disc();
        translate(P - (back_t + 0.3) * d) aimed() cylinder(r = seat_r, h = back_t + 0.8);
      }
      union() {
        translate([-500, -500, -500]) cube([1000, 1000, 499]);
        translate([0, 0, -2]) cylinder(r = collar_r - 0.5, h = collar_h + 1.5);
      }
    }
  else hull() {
    plate_disc();
    seat_disc();
  }
  translate([-plate_size / 2, -plate_size / 2, -plate_t]) cube([plate_size, plate_size, plate_t]);
}

// load = "back": where the driver's axis comes out of the collar's front, and the flare's radius there.
exit = (collar_h / d[2]) * d;
flare_r = (board_hole_d / 2 - collar_fit) - flare_wall - sqrt(exit[0] * exit[0] + exit[1] * exit[1]);
module flare_cut() {
  if (inset && flare) hull() {
    translate(P + (insert_depth + 2) * d) aimed() cylinder(d = opening_d + tunnel_extra, h = 0.01);
    translate([exit[0], exit[1], collar_h - 0.01]) cylinder(r = flare_r, h = 1.02);
  }
}
// Front loading: the pocket the frame slides into (straight in along the aim), the opening in
// front of it widening to the collar's front, and the basket's hole out the back.
pocket_r = frame_d / 2 + pocket_fit;
module front_cuts() {
  translate(P) aimed() cylinder(r = pocket_r, h = 200);
  // the opening's wall runs from the frame to the front, then a quarter-round bends it out into
  // the board's front instead of a sharp corner
  // the board's front. The quarter-round is a stack of short cones that share their edges exactly.
  r_o = collar_r - front_edge - roundover;  // where the rounding starts, one radius behind the front
  z0 = collar_h - roundover;
  steps = 8;
  function arc_r(k) = r_o + roundover * (1 - cos(k * 90 / steps));
  function arc_z(k) = z0 + roundover * sin(k * 90 / steps);
  hull() {
    translate(P) aimed() cylinder(r = pocket_r, h = 0.01);
    translate([0, 0, z0 - 0.01]) cylinder(r = r_o, h = 0.01);
  }
  for (k = [0 : steps - 1])
    translate([0, 0, arc_z(k)]) cylinder(r1 = arc_r(k), r2 = arc_r(k + 1), h = arc_z(k + 1) - arc_z(k));
  translate([0, 0, collar_h]) cylinder(r = arc_r(steps), h = 1);
  translate(P) aimed() translate([0, 0, -200]) cylinder(d = basket_d, h = 201);  // 1 mm into the pocket
}
module holes() {
  if (front) front_cuts();
  else { tunnel(); flare_cut(); }
  // driver screws. Bolts: straight through the solid behind the seat, with a flat spot behind it
  // for the washer and nut (where the plate is behind it, the flat spot is cut back through the
  // plate so the nut can be reached). Inserts: heat-set into the angled face.
  translate(P) aimed()
    for (i = [0 : bolt_count - 1])
      rotate([0, 0, bolt_angle + i * 360 / bolt_count])
        if (bolts) translate([bolt_circle_d / 2, 0, 0]) {
          translate([0, 0, -200]) cylinder(d = bolt_d, h = 201, $fn = 32);
          // a short slot running into the basket hole, so the two meet cleanly instead of grazing
          hull() for (x = [0, -8]) translate([x, 0, -200 - back_t]) cylinder(d = nut_room_d, h = 200, $fn = 40);
        }
        else if (front) translate([bolt_circle_d / 2, 0, -insert_depth]) cylinder(d = insert_d, h = insert_depth + 0.01, $fn = 32);
        else translate([bolt_circle_d / 2, 0, -1]) cylinder(d = insert_d, h = insert_depth + 1, $fn = 32);
  // plate screws, countersunk from the back
  for (sx = [-1, 1], sy = [-1, 1])
    translate([sx * (plate_size / 2 - plate_screw_inset), sy * (plate_size / 2 - plate_screw_inset), 0]) {
      translate([0, 0, -plate_t - 1]) cylinder(d = plate_screw_d, h = plate_t + 2, $fn = 32);
      translate([0, 0, -plate_t - 0.01]) cylinder(d1 = plate_screw_d * 2, d2 = plate_screw_d, h = plate_screw_d / 2, $fn = 32);
    }
}

module mount() { difference() { body(); holes(); } }
wall = front ? bolt_circle_d / 2 - (bolts ? bolt_d : insert_d) / 2 - basket_d / 2
             : bolt_circle_d / 2 - insert_d / 2 - (opening_d + tunnel_extra) / 2;
if (wall < 2) echo(str("WARNING: only ", wall, " mm between the screw holes and the ", front ? "basket hole" : "sound tunnel"));
if (front) {
  // the frame slides in along the aim: how close its path comes to the collar's edge, in the board
  reach = max([for (a = [0 : 2 : 358], k = [0 : 40]) let(
      q = P + pocket_r * [cos(a) * cos(toe) - sin(a) * sin(tilt) * sin(toe), sin(a) * cos(tilt), -cos(a) * sin(toe) - sin(a) * sin(tilt) * cos(toe)] + k * 1.5 * d)
    if (q[2] >= 0 && q[2] <= collar_h) sqrt(q[0] * q[0] + q[1] * q[1])]);
  echo(str("Collar wall beside the driver's frame: ", collar_r - reach, " mm"));
  if (collar_r - reach < 2) echo("WARNING: the frame won't pass through: make board_hole_d bigger");
  if (collar_r - front_edge - roundover < reach) echo("WARNING: the frame's pocket cuts into the roundover: make roundover or front_edge smaller");
  if (bolts) echo(str("Driver bolts: ", ceil((flange_t + back_t + 6) / 5) * 5, " mm long (flange ", flange_t, " + mount ", back_t, " + washer and nut)"));
  lip = P + flange_t * d;
  echo(str("Driver's lip behind the board's front: ", board_t - lip[2] - opening_d / 2 * sn, " to ", board_t - lip[2] + opening_d / 2 * sn, " mm"));
}
// The tunnel drifts off centre through the board: at the board's front it reaches this far out.
tunnel_reach = board_t * sqrt(1 - d[2] * d[2]) / d[2] + (opening_d + tunnel_extra) / 2 / d[2];
collar_wall = (board_hole_d / 2 - collar_fit) - tunnel_reach;
if (inset && !front) echo(str("Collar wall at its thinnest: ", collar_wall, " mm"));
if (inset && !front && flare) echo(str("Sound opening at the board's front: ", 2 * flare_r, " mm (", opening_d + tunnel_extra, " at the driver)"));
if (inset && !front && collar_wall < 2.5) echo("WARNING: the collar is too thin there: make board_hole_d bigger");
if (load == "front" && !inset) echo("WARNING: load = \"front\" needs inset = true: using the back layout");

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
