---
plan_id: 2026-12-10-09-45-58_comrade-structural-battery-cradles
title: Integrate solid-backed twin battery cradles into the Comrade torso
summary: Widen the chassis around two on-edge LiPo packs with filled supports, inward wire exits and removable straps.
status: past
created_at: 2026-12-10-09-45-58
---

# Structural battery cradles

Key: `[ ]` pending task, `[x]` completed task, `[?]` needs validation, `[-]` closed task

Approved higher-cradle layout with solid infill geometry below each bay, based on rev_0004 at 8d41d4c. Produce a single-part mutable rev_0005. Keep the front LCD envelope and center electronics footprint accessible. Derive sufficient transverse space for the brackets and LCD rather than fixing the sketch's minimum width. Pack, cable and strap fit remain provisional until measured and printed.

- [x] 1. Implement the width change, integral tapered buttresses, retainers, end stops, inward rear lead openings and removable strap passages in the design source and config.
- [x] 2. Build the single-part STL and 17 PNGs in output/comrade_torso_bottom/. Verify connected shell, sections at the roots, deck, ends and strap passage, both pack and wire clearances, mounting access, headroom, and LCD envelope.
- [x] 3. Record build provenance, fit assumptions and limits in the design README and journal. Archive the plan and check indexes.
