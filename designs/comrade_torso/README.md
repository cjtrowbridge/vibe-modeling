# Comrade two-piece torso

[Mid-torso STL](../../output/comrade_torso/mid_torso_rev_0004.stl) · [Upper-torso STL](../../output/comrade_torso/upper_torso_rev_0004.stl) · [Exploded view](../../output/comrade_torso/torso_exploded.png) · [Assembled view](../../output/comrade_torso/torso_isometric.png)

The current two-piece torso is rev_0004. The STL files are in their print poses. The mid-torso lies inverted on its broad mating rim; the upper torso lies on its base. Rotate the mid 180° around X and translate both STLs up 54 mm to reproduce the assembled product.

| Dimension | Candidate geometry |
| --- | --- |
| Main body | 187 mm wide × 158.14 mm deep. The rectangular lower footprint is 107 × 125 mm. |
| Flare | 40 mm rise, 45° left/right and 22.5° front/rear, measured from vertical. Run is 40 mm per side and 16.57 mm per end. |
| Split | 7 mm straight rim above the flare, joint at Z = 54 mm. Upper is 80 mm tall. |
| Pi | Plate seats at Z = 7 mm, upper plate face at Z = 14 mm, open torso top at Z = 134 mm. The upper base opening is 115 mm front-to-back × 85 mm across. |
| Front module interface | Flush 187 × 80 mm face with three pitched openings. Four 3.4 mm clearance holes at 163 × 52 mm centers match the rear face. The interior has 90° head recesses. Overall depth including the front is 158.14 mm. |
| Batteries | Two top-loading 143 × 27 mm seats for 140 × 25 × 47 mm packs. The last 20 mm of either pack opens inward even at the forward limit of the 3 mm longitudinal play. |

The upper deck and the inside vertical rim of the mid-torso each carry FRONT, BACK, LEFT and RIGHT engraved 0.7 mm deep. Read the directions in the installed robot frame. Front is −X and right is +Y.

## Installation and interfaces

1. Place the [111 × 79 mm Pi plate](../comrade_pi_baseplate/README.md) on the four mid-torso seating lands. The 97 × 65 mm outer pattern has 3.4 mm through-bores, reserved for eventual through-fastening to the pelvis. The future pelvis and screw length remain open.
2. The front accepts an independently designed faceplate. Its four screw axes are at ±81.5 mm across the face and 14 and 66 mm above the upper base. Keep interior hardware flush and check the hardware against the battery ends. A removable display faceplate can be iterated separately.
3. With packs removed, lower the upper straight over the installed stack. The upper aperture clears the bare plate by 2 mm per end and 3 mm per side. Any attachment projecting beyond 115 × 85 mm in the swept path needs a measured fit check. The mid's narrower baseplate seat locates the plate during initial installation.
4. With batteries out, drop four M3 × 20 socket-head screws through the upper recesses on **126 × 148 mm centers** (depth × width). Each 3.4 mm clearance bore continues through both halves. From below, raise a standard M3 hex nut (5.5 mm across flats, nominally 2.4 mm thick) through the opening in the sloping mid wall with a slim 5.5 mm nut driver, verified to a 9 mm outside-diameter envelope. Each 11 mm access bore ends at a flat bearing seat at installed Z = 41 mm. Hold the nut while tightening from above. The upper head recess is 6.5 mm across and 3.2 mm deep. The nominal grip is 3.8 + 13 = 16.8 mm, leaving about 0.8 mm of screw beyond the nut without washers. The four central Pi/pelvis holes are separate.
5. Thread each strap **before inserting the pack**. The two 16 × 4 mm rounded slots for that bay are horizontally aligned at local Z = 12 mm. Feed a nominal 12 mm strap straight from the Pi chamber through the inner divider and out through the exterior slot. Lay the strap flat in the 18 mm wide, 2.5 mm deep exterior recess, then return it through the center side window and over the pack. A single 2 mm thick strap has 0.5 mm nominal clearance behind a flat shoulder plate. The recess leaves 4.5 mm of sidewall at the sill. The segment beneath the pack lies in the exposed trough between two bed pads. Both mouths and the trough can be seen and reached with the pack removed. Keep the buckle above the pack. The inward wire exit points toward the rear (+X).
6. All four upright faces have four 3.4 mm module holes per face, with countersinks for flush 90° heads inside. Choose external hardware that clears installed packs. Three roofed openings on each mounting face split the original long unsupported window span. Install the shoulder screws from inside with each battery bay empty. Each 97 mm long inner battery guide stops 23 mm short of both end stops, rises 10 mm above the pack pads, embeds 3 mm into the deck and overlaps both pads by 3 mm. The straps retain the packs vertically. Longitudinal mounting rails join corner posts.

## Printing and evidence

The 7 mm base ring and both battery floors print directly on the bed. All mounting faces start within the same rectangular footprint. The pads and strap trough grow from the upper chassis. Mid receiver pads are continuous with both adjoining slopes. Four local Pi seating lands shorten the inverted ledge. Their flat contact surfaces still benefit from removable support inside the open mid-torso.

The assembly and print manifests are authoritative for this pair. The [full assembly review](../../output/comrade_torso/assembly_review_manifest.json) binds the installed STLs to the [build manifest](../../output/comrade_torso/build_manifest.json). The design includes no printable pelvis, electrical parts or separate hardware models.

```sh
python3 scripts/rebuild_stale_designs.py --all
python3 scripts/scad_build_all.py --design comrade_torso --config designs/comrade_torso/configs/rev_0004.json --audit-only
python3 scripts/scad_render_assembly_review.py --design comrade_torso --config designs/comrade_torso/configs/rev_0004.json --set full
```

## Candidate review record

For rev_0004, radial samples through the installed upper STL checked an 8 mm diameter straight tool path across each empty bay to all eight shoulder screw seats. Sections found 11 mm above the strap slot at the center of each guide, 7 mm of guide thickness and continuous material down into the deck.

Sections through the exported sidewalls confirmed 2.5 mm of relief across the nominal 12 mm strap from each exterior slot to the central window. The adjacent wall remains on the shoulder mounting plane. Depth checks located all eight engravings, leaving 6.3 mm at the upper deck and the mid rim. The installed Pi wire slots pass through the lower seat opening. Printed strap bend radius, shoulder fit and wiring connector dimensions remain unmeasured.

Both installed STLs have one connected, closed shell and a planar base at Z = 0. The inverted mid has 6,912 mm² of bed contact; the upper has 19,760 mm². Structural joins, material-width checks and hardware alignment passed for this candidate. Physical fit with the intended printer, nuts and driver and performance under load remain unverified.

Independent STL sections checked all four mid/upper bolt axes, four Pi/pelvis axes, both insertion paths and strap slots, both flare slopes and all sixteen modular-face holes. Vertical rays sampled at 24 angles showed shank clearance from above and below, and unobstructed access for a 9 mm driver to the nut face on each axis. The bearing annulus extends from 1.7 to 5.5 mm radius. The 13 mm land bridges both slopes above the nut. At the nut plane the socket cut retains at least 3 mm to the inner corner cavity and the adjacent exterior slopes. Below the seats the access bores intentionally open through the outer slopes. The 3.8 mm floor under each upper screw head exceeds the 3 mm minimum. Each pitched opening retains an 8 mm post and at least 9 mm above its roof. The original independent battery and Pi load paths remain integral with their respective leaves.

The slice check uses CuraEngine 5.0 on a generic 220 × 220 mm bed, a 0.4 mm nozzle and 0.2 mm layers. The inverted mid sliced to 270 layers, and the flat upper to 400 layers. The pitched windows keep their short roof spans. Inspect support placement at the inverted Pi seats and hardware openings for your printer.

The exact complete build contains 2 printable STLs and 34 part PNGs. The full assembly review adds 11 PNGs for a unified total of 2 STLs, 45 PNGs and 2 provenance manifests. The section view intersects the joint bore and the exploded view separates both leaves. This is a mutable review candidate.
