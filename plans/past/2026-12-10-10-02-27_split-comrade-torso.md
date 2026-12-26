---
plan_id: 2026-12-10-10-02-27_split-comrade-torso
title: Split and compact the Comrade torso for flat-bed printing
summary: Build the mid and upper chassis as separate mating print leaves, with shallow front and rear flares and a pass-through upper base.
status: past
created_at: 2026-12-10-10-02-27
---

# Split and compact the Comrade torso

Key: `[ ]` pending task, `[x]` completed task, `[?]` needs validation, `[-]` closed task

User-approved architecture, following the rev_0005 monolithic candidate. Create designs/comrade_torso as the two-leaf successor, retaining the previous design and artifacts. New package starts at rev_0001. Mid owns the Pi/pelvis axes, flare and receivers. Upper owns all electronics, battery features and service screw seats. The rim lies 54 mm above the mid bottom. Build and audit output/comrade_torso, review both installed leaves before rendering the assembly. Only mutable review STLs requested.

- [x] 1. Declare and build the two-part blockout and review its print poses and assembly hierarchy.
- [x] 2. Detail the 22.5° front/rear and 45° side slopes, removable upper floor, accessible corner fasteners, Pi passage, LCD pocket, twin bays and open-ended strap paths.
- [x] 3. Review and slice the exact installed STLs. Inspect seating, feature clearances, connected shells, bed contact and remaining support regions.
- [x] 4. Document results, update navigation, journal and indexes, archive plan and provide both STLs.
