---
plan_id: 2026-12-09-20-33-44_comrade-flared-torso-walls
title: Preview the Comrade torso walls at one-third stack height
summary: Extend the bottom frame with a parametric four-direction 45-degree flare and review the mounting faces.
status: past
created_at: 2026-12-09-20-33-44
---

# Preview the flared Comrade torso

Key: `[ ]` pending task, `[x]` completed task, `[?]` needs validation, `[-]` closed task

Baseline is comrade_torso_bottom rev_0001, with the straight opening and four outer bores. The proposed single-piece candidate is rev_0002. The first flare rises 40 mm from the frame top and projects 40 mm beyond each exterior edge. The clearance reference is 120 mm and the initial fraction is 1/3. The short face is front. The clarified section runs directly out and up. Preview the side and rear mounting patterns in the sloping faces themselves, without a vertical return. Use negative X as front.

- [x] 1. Record the approved cross-section and face mounting datum.
- [x] 2. Extend designs/comrade_torso_bottom/src/ with a parameterized wall module and configs/rev_0002.json, retaining the rev_0001 entry point. Integrate full-length wall and corner joins, verify 7 mm edge beams and preserve the baseplate interface.
- [x] 3. Place the four-hole M3 pattern on the two side and rear mounting faces. Keep the front and diagonal panels solid, according to the approved section.
- [x] 4. Build the single part into output/comrade_torso_bottom/ and inspect the STL and 17 PNGs. Check the second fraction parametrically, inspect corner and hole sections, measure wall and ligament dimensions, and verify plate installation, tool access and one connected shell.
- [x] 5. Record design decisions, render links and provenance in the design README and journal. Archive the completed plan and verify indexes. This review is a mutable visual candidate.

User-directed correction following the rev_0002 preview. The mounting patterns belong to the vertical faces above the flare. Measure total headroom from the mounted plate top.
- [x] 6. Build rev_0003 with solid slopes, a solid front upright and framed openings on both side uprights and the rear. Preserve the base interface and legacy configs.
- [x] 7. Verify the installed single-part mesh, face and bore layout, overlaps and widths, 120 mm clearance datum and output inventory. Update design docs and journal.
