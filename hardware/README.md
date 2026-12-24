# 3D-printed parts

Parametric OpenSCAD models. Open a `.scad` file in [OpenSCAD](https://openscad.org/), change the
values at the top to your measurements, press F6 to render, then **File → Export → STL**.
The `.stl` files here are built from the placeholder values: **measure before printing for real.**

![Switch plate, stem cap, encoder bracket](preview.png)

| File | Part | Qty | Measure first |
|---|---|---|---|
| `switch_plate.scad` | Plate for 5 Kailh Box switches behind the key bank | 1 | `key_pitch` (key centre spacing), `key_offset_y` |
| `stem_cap.scad` | Adapter from the switch stem to the original key; skirt is the ~3 mm hard stop | 5 + spares | `pusher_h`, `style` (pad or socket), `stem_above_housing` |
| `encoder_bracket.scad` | Holds an EC11 encoder in line with an original knob shaft | 4 | `shaft_height`, `tab_offset` |
| `speaker_baffle_mount.scad` | Angled mount for a Dayton PA130-8, inset into the speaker board: aims it up at seated ears and out | 1 right + 1 left | `speaker_height`, `ear_height`, `listen_distance`, `bolt_circle_d`, `frame_d`, `flange_t`, `board_t` |

Print in PETG. Plate: flat, 100% infill around the cutouts. Stem caps: upright, 0.12–0.16 mm
layers; print one, check it presses onto a switch snugly (raise or lower `fit`), then print
the rest. Brackets: base flat on the bed.
Speaker mounts: the collar (board side) down on the bed, with supports touching the build plate
only (under the plate, and the angled seat inside the pocket); 4 perimeters, 30%+ infill,
M4 x 30 bolts through the mount for the driver, with washers and nuts behind (or `fasteners =
"inserts"` for heat-set inserts), foam gasket tape between the plate and the board and under
the driver's flange. The angle is worked out from where you sit (the render prints it). The
Philco's speaker board has the original speaker's 10.75" hole, so cut a new board the same size
(15.25" x 12.25", 1/2" ply or MDF) with two 6-1/4" round holes. Each mount screws to the back of
the board with its collar filling a hole, flush with the front, and the driver drops in from the
front into an angled pocket in the collar: the near edge of its frame is flush with the board's
front, so nothing sticks out into the grille cloth and the cone is as far forward as it can be
(its lip is 4-38 mm behind the front, against 28-63 mm screwed on behind). `load = "back"` is that
older layout, in a 5-1/2" hole. `speaker_board_pattern.svg` is the full-size pattern with both
holes and the screw marks (print 1:1, seen from the front).
`speaker_assembly_view.scad` draws the board put together, with a red arrow along each driver's
aim (a picture, not a part):

| Behind the board | Side (listener to the left) | From above (listener at the bottom) |
|---|---|---|
| ![Back](img/speaker_board_back.png) | ![Side](img/speaker_board_side.png) | ![Top](img/speaker_board_top.png) |
| **Front (grille side)** | **Mount, back** | **Mount, front: the driver's pocket** |
| ![Front](img/speaker_board_front.png) | ![Driver side](img/speaker_mount_driver_side.png) | ![Board side](img/speaker_mount_board_side.png) |

Cut through the right-hand driver (listener to the left): the frame sits in the angled pocket with
its near edge at the board's front, and the opening widens from the frame to the collar's front,
where a 3 mm roundover bends it out into the board's front instead of a sharp corner.

![Cutaway](img/speaker_mount_cutaway.png)

Command line:

```
openscad -o switch_plate.stl -D key_pitch=24.5 switch_plate.scad
openscad -o stem_cap.stl -D 'style="socket"' -D pusher_h=9 stem_cap.scad
openscad --export-format binstl -o speaker_baffle_mount_right.stl -D 'side="right"' -D speaker_height=380 -D ear_height=1050 speaker_baffle_mount.scad
openscad --export-format binstl -o speaker_baffle_mount_left.stl -D 'side="left"' -D speaker_height=380 -D ear_height=1050 speaker_baffle_mount.scad
openscad -o speaker_board_pattern.svg -D 'part="board"' speaker_baffle_mount.scad
```
