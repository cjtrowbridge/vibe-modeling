---
plan_id: 2026-12-09-20-44-00_comrade-front-lcd
title: Mount the Hosyond 2004 LCD in the Comrade front upright
summary: Center the visible display in the front face and verify a rear-mounted interface against the torso and the module.
status: past
created_at: 2026-12-09-20-44-00
---

# Comrade front LCD

Key: `[ ]` pending task, `[x]` completed task, `[?]` needs validation, `[-]` closed task

Baseline is comrade_torso_bottom rev_0003. Proposed single-part candidate is rev_0004. The front is the short −X upright, 173 × 87 mm from Z = 47 to 134 mm. Center the visible display on the torso midline at Z = 90.5 mm. Rear insertion keeps the electronics accessible from the open top. The user photo and [Hosyond manual](https://manuals.plus/asin/B0C1G9GBRZ) give a nominal 98 × 60 × 10 mm module envelope. A [comparable Raystar drawing](https://www.raystar-optronics.com/character-lcd-display-module/RC2004A.html) supplies provisional mounting centers of 93 × 55 mm. Parameterize the aperture, bezel offset, hole size and spacing, support height and rear connector envelope. Exact board and cable fit require measurements or a coupon.

- [x] 1. Establish a rear-mounted mechanical reference with the screen centered, display upright, and connector directed into the torso.
- [x] 2. Add the parametric viewing aperture and four fastener supports in designs/comrade_torso_bottom/src/ and configs/rev_0004.json. Derive the opening from the viewing area plus clearance, and set support height to avoid clamping the glass.
- [x] 3. Check the nominal module, mating screws, tool access and cable envelope against the plate and 120 mm Pi volume. Measure wall ligaments and support overlaps; mark uncertain physical interfaces unverified.
- [x] 4. Build and inspect one STL and 17 PNGs in output/comrade_torso_bottom/, including the actual front view. Record config and source provenance, update design docs and journal, and archive the plan after the approved work.
