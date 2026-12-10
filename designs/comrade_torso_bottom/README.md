# Comrade torso bottom frame

The short edges face front and back. The frame is 93 mm wide, 125 mm deep and 7 mm high. Four continuous 23 mm rails surround a 47 × 79 mm opening, measured between straight edges. Each rail extends 7 mm outside the electronics plate and supports 16 mm of its underside. Each rail meets its two perpendicular neighbors through integral 23 × 23 mm corner regions. The corner bores pass through the full ring.

## Centered Hosyond LCD mount, rev_0004

[Front view (−X)](../../output/comrade_torso_bottom/comrade_torso_bottom_rev_0004_ortho_left.png) · [Printable torso](../../output/comrade_torso_bottom/comrade_torso_bottom_rev_0004.stl) · [Config](configs/rev_0004.json)

The 74 × 23 mm viewing aperture is centered on the short front upright at Z = 90.5 mm. Four internally accessible blind bosses support the board. The bezel sits 0.5 mm behind the inner wall under the provisional 10 mm projection assumption. The room from the installed Pi plate top to the torso rim remains 120 mm.

| Interface | Dimensions and basis |
| --- | --- |
| Hosyond module | Approximate 98 × 60 × 10 mm envelope from the [product manual](https://manuals.plus/asin/B0C1G9GBRZ) and supplied image. The manual does not dimension the assembled backpack and plug. |
| Display and mounting pattern | Provisional 77 × 25.2 mm viewing area, 70.4 × 20.8 mm active characters and 93 × 55 mm hole centers from the [comparable Raystar RC2004A drawing](https://www.raystar-optronics.com/character-lcd-display-module/RC2004A.html). The aperture includes clearance around every character and masks the outer blue border. The assumed display-to-PCB center offset is zero, configurable in torso Y/Z. |
| Support and retention | Four 9 mm bosses extend 10.5 mm inward and embed 3 mm into the wall. Provisional M2 × 8 screws enter from the PCB rear into 8 mm deep, 1.6 mm smooth tap pilots. With an assumed 1.6 mm PCB the screws engage 6.4 mm, leaving 1.6 mm tip clearance. Tap the bosses for M2 × 0.4 after checking a print in the intended material. Confirm the PCB hole size and screw-head seating on the actual module. |
| Installed clearance | A provisional 20 mm behind the PCB reserves space for the backpack and cable. Together with the supports and board this projects 32.1 mm from the inside front wall, leaving 7.9 mm before the vertically projected Pi baseplate footprint. The actual plugged-in cable path, component overhang and bezel projection need physical checks. |

Install the LCD through the open top before the Pi stack, with the display facing forward and text upright. Seat the PCB corners against the posts, then tighten the four screws from inside with a slim driver. Service with the Pi stack removed if needed. The black bezel, board and screw heads are behind the exterior panel. For an envelope preview, load the rev_0004 parameters in OpenSCAD with `lcd_preview=true` and use F5. The reference display is excluded from the STL.

The complete single-part output contains one STL and 17 PNGs. Installed mesh sections at all four boss axes, walls and roots confirmed continuous attachment and blind bore floors. Each boss retains at least 3.49 mm radial material at nominal M2 thread diameter. The window leaves 32 mm vertically and 49.5 mm laterally to the outer upright edges. The closest nominal boss outline is over 14 mm from the window. The mesh is closed and connected. Regression probes passed for base mounts, solid slopes, the open uprights and their mounting holes. This is a CAD fit check; physical fit, retention strength and slicer paths remain unverified.

```sh
python3 scripts/scad_build.py --design comrade_torso_bottom --config designs/comrade_torso_bottom/configs/rev_0004.json
```

SHA-256 values are `4de56dc05faf25f2e28edb80ed2bbdd4da3e63655b38dc7bdc9d4329d62bc2bb` for the config, `7b12bc62e94ed73d9cdd9a73c4fbad372d3b5e702c5aa5712ba83e06d98129e1` for the STL and `c88424a95f66b537cce7444c418721c5d558be495935117a1915c14503054c95` for the concatenated source files in rev_0003 order with front_lcd.scad immediately before main.scad.

## Upper torso, rev_0003

[Build config](configs/rev_0003.json)

The electronics plate sits on the frame at Z = 7 mm. Its upper surface is at Z = 14 mm. The four solid 45° panels end at Z = 47 mm. From that wide rim, 87 mm vertical walls reach Z = 134 mm, giving exactly 120 mm from the installed plate top to the open top plane. The rim measures 173 mm across and 205 mm front to back. Changing the flare fraction shifts the start of the uprights and recalculates their height against the same plate datum.

The short front (−X) is solid. The left and right uprights each have a 159 × 41 mm window within four M3 holes on 177 × 59 mm centers. The rear upright has a 127 × 41 mm window within a 145 × 59 mm pattern. All twelve bores are 3.4 mm diameter and horizontal. Each upright uses a 7 mm wall gauge and 23 mm frame rails. The axes sit 14 mm from the outer edges. This leaves 12.3 mm to the outer edge and a projected 7.3 mm beyond the bore toward each window edge. Adjacent corner hardware clears the 7 mm returns with a 9 mm socket envelope. The original four floor bores mount the electronics baseplate.

The upright shell embeds 3 mm down into the solid flare along its full perimeter. Its tapered foot retains 4 mm of wall width at the deepest overlap. The window rails terminate in continuous corner posts at both ends. The 7 mm gauge above the rim leaves a clear interior of 159 × 191 mm. The top is open. A future lid entering this volume would reduce usable headroom.

OpenSCAD produced one connected closed STL and 17 PNGs. Mesh checks confirmed the bounds, base mounting holes, solid slopes, upright bore axes, window boundaries, rail sections and 7 mm wall gauge. The installed plate-to-rim height is a CAD dimension. Physical stack fit, print behavior and arm loading remain unverified.

```sh
python3 scripts/scad_build.py --design comrade_torso_bottom --config designs/comrade_torso_bottom/configs/rev_0003.json
```

SHA-256 values for this build are `c8473d2dafd5a9a6ce92704f97ac6931577fa9b083e03b69f6cfe561ada0274f` for the config, `8f4de332cabef34700aa7f7977920cef1a7273fdef8ca90147efba906352022d` for the STL and `5096d69649c957ba2e048eb26cb7051008805d044647037add0275edf6d98f30` for concatenated SCAD sources in the rev_0002 order with upright_walls.scad immediately before main.scad.

## Earlier slope-only preview, rev_0002

Four faces rise outwards at 45° from the top of the frame (Z = 7 mm). Negative X is front. The top stays open. At 40 mm rise, the rim measures 173 mm wide × 205 mm deep at Z = 47 mm. The short front is solid. Both sides and the rear each carry four 3.4 mm through-bores normal to the slope. Their rectangular pattern is 107.6 mm wide on the sides, 75.6 mm wide on the rear and 25.17 mm tall along each slope. The original base pattern and rectangular opening are retained.

Set `rise_fraction` in [rev_0002.json](configs/rev_0002.json). Both rise and outward travel equal `stack_clearance × rise_fraction`. The default is one third of 120 mm. The model enforces sufficient clearance for two mounting rows. A second build at one half measured 60 mm rise and travel on each face, giving a 213 × 245 mm rim.

The walls have a 7 mm normal gauge above the baseplate seating relief. The 6.5 mm root skirt overlaps the full frame height. The flare root overlaps both skirt and frame by 3 mm, allowing 0.5 mm clearance per side around the electronics plate. Each panel joins the base and both of its neighbors in a single solid corner. The upper row leaves 7 mm beyond the bore on the inner sloping face. Through-holes allow external hardware with internal nut access. Assumed socket OD is 9 mm.

The installed STL has one closed shell. Sections at root, mid-face and corners and probes at the wall and floor bores passed. All 17 expected views and the single STL were reviewed. Load capacity, physical fit and slicer performance remain unverified.

```sh
python3 scripts/scad_build.py --design comrade_torso_bottom --config designs/comrade_torso_bottom/configs/rev_0002.json
```

SHA-256 values are `a5bde4137e34f5dae87fc09f4c4e600d70ac6a50d24279d88e6394d760c6abc4` for the config, `509e063f3deea3b196f07b0053dcf81b736fc44b8e96351aa323520cb43cbd22` for the STL and `570b04e14edbfdded6d6b0e286b001d4f2b217800fa4beaf50e88420548896b7` for concatenated sources in the flat-frame order below with flared_walls.scad immediately before main.scad.

## Baseplate and hardware

Use the [Comrade rev_0001 electronics baseplate](../comrade/README.md). The frame shares its XY datum. X follows the long sides, Y runs across the robot. In frame coordinates the baseplate underside seats at Z = 7 mm and its upper face is at Z = 14 mm. Allow approximately 120 mm above that face for the assembled electronics, subject to measurement.

- Drop four M3 socket-head screws down through the existing top counterbores and the frame’s 3.4 mm clearance bores. The centers are 65 mm across by 97 mm front to back. Each axis sits 14 mm from its two adjacent exterior edges.
- The nominal hardware choice is M3 × 16 with a 5.5 mm across-flats, 2.4 mm thick hex nut and no washer. The 3.8 mm baseplate counterbore floor plus 7 mm frame gives 10.8 mm grip. The screw projects 5.2 mm below the frame and 2.8 mm past the nut. Allow room below for that projection and a socket up to 9 mm outside diameter.
- Seat the four electronics screws in the baseplate underside recesses before placing the plate on the frame.

## Flat frame verification, rev_0001

For rev_0001, the mid-height STL section has one exterior contour, one central opening and four mounting bores. The installed electronics baseplate STL section at Z = 3.5 mm and the frame section at Z = 3.5 mm have identical outer bore centers. With the plate translated up 7 mm, its flat underside seats on the frame top. The frame has one connected shell and every triangle edge has two incident faces.

Both rail midpoint sections retain 23 mm width and the full 7 mm height. Sections through the outer mounting axes retain 12.3 mm to the exterior. The rails extend 7.3 mm inboard of each bore’s inner tangent along both perpendicular directions before the nominal opening edge. The shortest bore-to-opening distance is diagonal. All four stations measure 11.03 mm to the rectangular opening corner on the STL. Each corner connects both neighboring rails through the entire 7 mm height. Minimum wall thickness, internal edge width and required structural overlap are 3 mm, with the larger rail and mounting margins enforced in the model.

Single-part rebuild from the repository root:

```sh
python3 scripts/scad_build.py --design comrade_torso_bottom --config designs/comrade_torso_bottom/configs/rev_0001.json
```

OpenSCAD 2021.01 produced one STL and all 17 expected PNGs in `output/comrade_torso_bottom/`. All previews were reviewed. The output directory inventory and mesh checks passed. Physical screw fit, installed hat and cable clearance, slicer paths and load capacity remain unverified.

| SHA-256 record | Digest |
| --- | --- |
| Config | `664741e18ddd0dde2171b7d9ada6457286086827ee70f3345e6a9b6f808a0999` |
| STL | `5fdb7e22cbd354eff8b1c8ffb3096a1447dd6f2cdc0098e72dd3309e0f2b9f16` |
| Source bytes concatenated in the order below | `7b40bc4ff8a8be93b0aeb464b8484118b137a68d0bd742d85ca72cb4703cec49` |

Source order is the core base defaults, core_base.scad, frame defaults, bottom_frame.scad and frame main.scad. The shared core source was at commit `8f266cf` for this build.
