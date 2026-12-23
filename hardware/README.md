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
| `speaker_baffle_mount.scad` | Angled mount for a Dayton PA130-8 on the back of the speaker board: aims it up at seated ears and out | 1 right + 1 left | `speaker_height`, `ear_height`, `listen_distance`, `bolt_circle_d`, `opening_d`, `board_t` |

Print in PETG. Plate: flat, 100% infill around the cutouts. Stem caps: upright, 0.12–0.16 mm
layers; print one, check it presses onto a switch snugly (raise or lower `fit`), then print
the rest. Brackets: base flat on the bed.
Speaker mounts: the collar (board side) down on the bed, with supports under the plate touching
the build plate only; 4 perimeters, 30%+ infill, M4 heat-set inserts for the driver screws, foam
gasket tape between the plate and the board and between the driver and the mount. The angle is
worked out from where you sit (the render prints it). The Philco's speaker board has the original
speaker's 10.75" hole, so cut a new board the same size (15.25" x 12.25", 1/2" ply or MDF) with two
5-1/2" round holes: each mount's collar fills one, flush with the front, with the angled sound
tunnel inside it. `speaker_board_pattern.svg` is the full-size pattern with both holes and the
screw marks (print 1:1, seen from the front). `inset = false` gives a plain plate and an oval hole
instead.
`speaker_assembly_view.scad` draws the board put together, with a red arrow along each driver's
aim (a picture, not a part):

| Behind the board | Side (listener to the left) | From above (listener at the bottom) |
|---|---|---|
| ![Back](img/speaker_board_back.png) | ![Side](img/speaker_board_side.png) | ![Top](img/speaker_board_top.png) |
| **Front (grille side)** | **Mount, driver side** | **Mount, board side** |
| ![Front](img/speaker_board_front.png) | ![Driver side](img/speaker_mount_driver_side.png) | ![Board side](img/speaker_mount_board_side.png) |

Cut through the right-hand driver (listener to the left): the sound tunnel widens from 110 mm at the
driver to about 126 mm at the board's front, like a short horn, so the deep side of the angled
mount doesn't act as a tube in front of the cone.

![Cutaway](img/speaker_mount_cutaway.png)

Command line:

```
openscad -o switch_plate.stl -D key_pitch=24.5 switch_plate.scad
openscad -o stem_cap.stl -D 'style="socket"' -D pusher_h=9 stem_cap.scad
openscad -o speaker_baffle_mount_right.stl -D 'side="right"' -D speaker_height=380 -D ear_height=1050 speaker_baffle_mount.scad
openscad -o speaker_baffle_mount_left.stl -D 'side="left"' -D speaker_height=380 -D ear_height=1050 speaker_baffle_mount.scad
openscad -o speaker_board_pattern.svg -D 'part="board"' speaker_baffle_mount.scad
```
