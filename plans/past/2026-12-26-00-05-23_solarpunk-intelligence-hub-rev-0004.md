---
plan_id: 2026-12-26-00-05-23_solarpunk-intelligence-hub-rev-0004
title: Solarpunk intelligence hub rev_0004
summary: Thicken the hanging plate, recess hardware and add a tied breadboard beside the Pi and camera.
status: past
created_at: 2026-12-26-00-05-23
---

# Solarpunk intelligence hub rev_0004

Key: `[ ]` pending task, `[x]` completed task, `[?]` needs validation, `[-]` closed task

Installed baseline is rev_0003. Last print warped. Exact print settings, bow, screw heads, tie thickness and PCB underside clearances are unknown. Proposed dimensions in mm are provisional pending fit checks.

- [x] 1. Prepare a mutable candidate under designs/solarpunk_intelligence_hub/.
  - [x] 1.1 Preserve prior configs and add configs/rev_0004.json for a 169 × 194 × 7 plate retaining all eight hanging slots.
  - [x] 1.2 Update src/lib/defaults.scad and src/parts/solarpunk_intelligence_hub.scad for a portrait Pi with camera centered above it at left and landscape screen above a 100 × 60 breadboard at right. Remove relays, collars and raised markings.
  - [x] 1.3 Retain corrected patterns and twelve Ø3.2 bores with rear Ø7 × 3.5 counterbores for heads up to Ø6 × 3.
  - [x] 1.4 Add two aligned pairs of Ø10 holes outside the breadboard long edges at quarter points with 6 × 2 rear channels for ties up to 5 × 1.5 and locks on front.
  - [x] 1.5 Update src/parts/backplane_blockout_mockup.scad and declare assembly.json for plate and reference review, preserving parts.json identities.
- [x] 2. Verify the candidate.
  - [x] 2.1 Assert 3 mm minimum walls and overlap, edge margins, cut pairs, connected channel ends, residual floors and hanging support paths.
  - [x] 2.2 Validate assembly contract and build the complete new config via scad_build_all.py into output/solarpunk_intelligence_hub/ (installed auto-selection points to rev_0003).
  - [x] 2.3 Audit installed manifest and inspect STL connectivity, sections, hole coordinates, hardware access, strap path, component clearance and PNGs.
  - [x] 2.4 Generate and audit artifact-bound assembly review and record findings.
  - [x] 2.5 Document slicer, flatness and physical hardware checks including a fit coupon where uncertain. Leave untested claims unverified.
- [x] 3. Update records.
  - [x] 3.1 Reconcile docs/solarpunk_series.md and design README.md with baseline and candidate evidence.
  - [x] 3.2 Update plan, regenerate and check indexes, append journal and review scoped diff before requesting commit approval.

Approved 2026-12-26. Main dispatch retains the prior source in src/legacy/
and adds review views. Complete build and full review passed. Physical tests
and slicing are documented follow-ups outside the STL delivery.
