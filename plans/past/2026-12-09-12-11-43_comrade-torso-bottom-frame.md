---
plan_id: 2026-12-09-12-11-43_comrade-torso-bottom-frame
title: Build the Comrade torso bottom frame
summary: Model and verify a single open-center frame beneath the existing electronics baseplate.
status: past
created_at: 2026-12-09-12-11-43
---

# Build the Comrade torso bottom frame
Key: `[ ]` pending task, `[x]` completed task, `[?]` needs validation, `[-]` closed task

Approved geometry, baseline 8f266cf and Comrade rev_0001. Center a 125 × 93 × 7 mm frame under the 111 × 79 mm Comrade rev_0001 plate. Its 7 × 7 mm perimeter sits outside the plate footprint. Four integral corner lands extend inward under the plate and receive its four downward M3 screws on 97 × 65 mm centers. Use clearance bores and accessible hex nuts below. The approximately 120 mm electronics stack above the baseplate is a reference for later torso work.

Orientation viewed from above: the short edges form the front and back faces. The long edges form the left and right sides. The proposed frame is 93 mm wide and 125 mm deep, with the mounting pattern 65 mm across and 97 mm front to back. In the existing baseplate datum X runs front to back and Y runs across the torso.

- [x] 1. Create designs/comrade_torso_bottom/ with a single-part OpenSCAD source, rev_0001 config and README, and link the interface from designs/comrade/README.md.
  - [x] 1.1 Define the mating datum, mounting coordinates and screw/nut/tool envelopes from the existing Comrade interface.
  - [x] 1.2 Model the open frame and connected corner lands with 3.4 mm bores, preserving a continuous 7 × 7 mm perimeter and access to the inner stack screws.
- [x] 2. Verify the part and mounting interface.
  - [x] 2.1 Assert beam dimensions, intact corner load paths, structural overlap and post-cut ligaments.
  - [x] 2.2 Build the single part into output/comrade_torso_bottom/ using scad_build.py and inspect the STL, renders and sections at beam midpoints, corner joins and bores.
  - [x] 2.3 Check alignment, seating, nut and tool clearance against the existing baseplate and document hardware dimensions, protrusion and any physical checks still pending.
- [x] 3. Record verification in the design README and daily journal, update plan status and regenerate and check indexes.

## First candidate and requested correction

The first candidate built with one closed connected shell, 7 × 7 mm rails and four projecting corner tabs. Its 17 rendered views and mesh sections showed that the holes were carried by the tabs. The user requested continuous edges extending inboard of the mounting bores. The first build is superseded for design review.

Approved revision, confirmed by the user. Keep the approved exterior, height, axes and four outer fastener locations. Replace the four tabs with a continuous ring, 23 mm wide in plan and 7 mm tall. At each exterior edge the outer mounting axis is 14 mm inboard. The full rail extends 7.3 mm beyond the inside tangent of the 3.4 mm bore. Relieve the central opening locally at the four inner electronics screw axes with 7.5 mm diameter tool envelopes. Where a relief approaches a mounting bore diagonally, the nominal shortest ligament is 5.86 mm. Guarantee at least 5.8 mm there and at least 7 mm along the rail axes. These are geometric criteria; load capacity requires separate evidence.

- [x] 4. Replace projecting tabs with the continuous ring and local tool clearances.
- [x] 5. Rebuild the single-part artifacts, section all four mounting stations and verify remaining widths and inner screw access on the STL before accepting the replacement.

- [x] 6. Apply the user correction: remove the four inner reliefs, verify the straight rectangular opening and four outer bores, and refresh the build and interface record.
