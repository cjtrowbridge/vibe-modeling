# Project Overview and Agent Guidelines

This repository is a reusable OpenSCAD modeling pipeline. Documentation, plans,
and playbooks are executable workflow policy.

## 1. Policy Layers and Precedence

This root `AGENTS.md` is the canonical host policy.

The `agentic-pipelines/` submodule supplies the reusable upstream framework
baseline. Read `agentic-pipelines/AGENTS.md` for pipeline-specific routing, but
do not apply it blindly. This host deliberately mounts the framework at
`./agentic-pipelines`, overriding upstream examples that use `./pipelines`.
Resolve policy in this order:

1. This root `AGENTS.md` and explicit user instructions.
2. Host-managed `playbooks/`, `references/`, `templates/`, and `scripts/`.
3. Matching files under `agentic-pipelines/` only when the host has no applicable artifact.

Host policy overrides upstream policy on conflict. In particular, this repository
does not use kanban. Do not create kanban directories, files, templates,
references, playbooks, startup steps, or completion requirements unless the user
explicitly approves a future policy change.

Never edit files inside `agentic-pipelines/` as part of host work. Update its Git pointer and
synthesize affected host files through the submodule-update playbook.

## 2. Documentation Integrity

Any code, workflow, architecture, or repository-layout change must be reflected in
documentation in the same task. Review and update when relevant:

1. `README.md`: project structure, commands, and user-facing workflow.
2. `AGENTS.md`: canonical host rules and artifact indexes.
3. `playbooks/*.md`: repeatable execution workflows.
4. `references/**` and `templates/*.md`: shared operational and engineering guidance.
5. `journal/*.md`: approved repository-state checkpoints.
6. `docs/solarpunk_series.md`: all details of the `solarpunk_*` designs, whenever they change.
7. `downtime/*` and `docs/*`: maintenance and supplemental artifacts.

## 3. Plan-Governed Operational Protocol

Required cycle:

Prompt -> Select/Create Plan -> Request Approval -> Execute Approved Plan Items ->
Update Plan -> Update Docs -> Verify -> Journal Checkpoint -> Commit

1. Seek a relevant host playbook first, falling back to `agentic-pipelines/` only when no
   host artifact applies.
2. Check `plans/current/index.md` for an active governing plan.
3. Before substantial changes, create or refine an atomic plan, identify missing
   information, list expected files and verification, and request approval.
4. Promote a plan from `future` to `current` immediately before substantial edits.
5. Execute only approved checklist items. Stop and request a plan revision if
   evidence requires materially different work.
6. Mark completed items `[x]`, uncertain items `[?]`, and deliberately closed or
   de-scoped items `[-]`.
7. Archive a plan to `past` when no execution remains.
8. Regenerate indexes after plan changes:

   ```bash
   python scripts/regenerate_plan_indexes.py --repo-root .
   ```

9. Verify indexes with:

   ```bash
   python scripts/regenerate_plan_indexes.py --check --repo-root .
   ```

Small, read-only discovery does not require its own plan. A user's explicit
approval of a clearly presented atomic strategy may authorize its matching plan
items without a redundant approval prompt.

## 4. Journal and Downtime Policy

Repository-state changes must be recorded in today's `journal/YYYY-MM-DD.md`
before commit. Journal work logs are append-only unless the user asks otherwise.
`Today's Intentions` and `Notes / Reflections` are user-only; agents may insert
only verbatim user-provided text and otherwise leave `-`.

Downtime tasks are optional and report-only. They may create one recommendation
report under `downtime/reports/pending/` but may not directly implement findings.
Implementation requires an approved active plan. Before the final summary, list
any pending reports other than the directory README.

## 5. Git Checkpoints

When working in Git:

1. Check `git status -sb` before and after the task.
2. Do not assume unrelated or untracked files belong to the task.
3. Review the complete intended diff.
4. Update the active plan, documentation, and journal before commit.
5. Suggest a task-scoped imperative commit message.
6. Request explicit approval before committing or pushing unless the user already
   approved that exact action.
7. Commit each approved completed checkpoint. Push only when requested or approved.

## 6. Required Playbook Index

- `playbooks/how_to_create_and_maintain_task_execution_plans.md` - Create, approve, execute, and archive atomic task plans.
- `playbooks/how_to_bootstrap_framework_submodule_into_host_repo.md` - Bootstrap the upstream framework without overwriting host policy.
- `playbooks/how_to_update_submodule_and_synthesize_host_overrides.md` - Update the submodule through three-way host synthesis.
- `playbooks/how_to_commit_and_push_changes.md` - Review, approve, commit, and optionally push changes.
- `playbooks/how_to_commit_and_push_journal_checkpoints.md` - Record and commit journal checkpoints.
- `playbooks/how_to_create_a_new_playbook.md` - Create a repeatable operational playbook.
- `playbooks/debugging_changes_that_lead_to_errors.md` - Diagnose failures through evidence and controlled experiments.
- `playbooks/how_to_use_downtime_to_improve_the_framework.md` - Produce report-only maintenance recommendations.
- `playbooks/how_to_iterate_openscad_designs.md` - Iterate, build, and revise OpenSCAD designs.
- `playbooks/how_to_add_a_new_cad_design.md` - Add a design using shared folder conventions.
- `playbooks/how_to_define_and_verify_canonical_product_decomposition.md` - Lock product, subassembly, and printable-leaf ownership before modeling.
- `playbooks/how_to_create_and_review_multipart_assembly_artifacts.md` - Render, audit, and review provenance-bound multipart assemblies throughout iteration.
- `playbooks/how_to_design_and_verify_structural_openscad_joins.md` - Verify structural overlap, connectivity, and material width.
- `playbooks/how_to_create_verify_and_publish_immutable_openscad_revisions.md` - Develop mutable candidates and publish verified immutable revisions.
- `playbooks/how_to_build_install_and_audit_manifest_driven_openscad_designs.md` - Build and audit complete manifest artifact sets.
- `playbooks/how_to_add_change_or_remove_parts_from_a_design_manifest.md` - Safely change authoritative part identities and counts.
- `playbooks/how_to_migrate_legacy_openscad_designs_to_current_governance.md` - Bring legacy designs into current layout and governance truthfully.
- `playbooks/how_to_review_cad_changes_for_risk_and_regression.md` - Review CAD diffs and downstream consumers for regressions.
- `playbooks/how_to_create_and_use_openscad_sections_probes_and_crops.md` - Produce governed temporary inspection geometry.
- `playbooks/how_to_record_cad_verification_and_artifact_provenance.md` - Record reproducible structural and artifact evidence.
- `playbooks/how_to_modify_and_regression_test_cad_build_automation.md` - Protect build-script CLI, safety, and provenance contracts.
- `playbooks/how_to_model_real_world_interfaces_from_photos_and_measurements.md` - Convert incomplete physical references into explicit parametric assumptions.
- `playbooks/how_to_design_and_validate_fit_clearances_and_tolerance_stacks.md` - Verify functional clearances independently from structure and epsilon.
- `playbooks/how_to_create_fit_test_coupons_and_partial_prints.md` - Validate risky interfaces with production-derived test prints.
- `playbooks/how_to_apply_physical_print_feedback_to_a_new_revision.md` - Turn measured print feedback into traceable new revisions.
- `playbooks/how_to_slice_large_objects_for_flat_bed_printing.md` - Preserve useful build volume with real planar bed contact, protected major interfaces, and verified reassembly.
- `playbooks/how_to_design_split_print_parts_and_verify_reassembly.md` - Split oversized parts while preserving alignment and load paths.
- `playbooks/how_to_design_and_verify_fasteners_mounting_bosses_and_recesses.md` - Verify complete hardware, boss, and tool envelopes.
- `playbooks/how_to_design_and_verify_mating_sliding_and_moving_parts.md` - Verify installation and swept envelopes for moving assemblies.
- `playbooks/how_to_verify_print_orientation_supports_and_build_volume.md` - Validate transformed bounds, orientation, supports, and layer behavior.
- `playbooks/troubleshooting_openscad_cli_render_and_export_failures.md` - Diagnose toolchain, CGAL, render, and export failures.
- `playbooks/how_to_recover_missing_stale_or_untrusted_cad_artifacts.md` - Rebuild governed outputs without mixing or rewriting revisions.
- `playbooks/how_to_manage_reference_mockups_and_non_printable_geometry.md` - Classify printable, reference, preview, cutter, and probe geometry.
- `playbooks/how_to_migrate_design_todos_and_revision_plans_into_host_plans.md` - Move unfinished design work into the host plan lifecycle.
- `playbooks/working_with_ten_inch_racks.md` - Apply versioned rack geometry, hardware, depth, conformance, and validation rules.

For any load-bearing, enclosure, mounting, rail, rim, lip, boss, or joined CAD
geometry, the structural-joins playbook is mandatory.

## 7. References and Templates Index

Operational references:

- `references/interaction_checkpoints_and_automation_boundaries.md` - Approval and automation boundaries.
- `references/verification_patterns_for_docs_and_policy.md` - Usability checks for policy artifacts.

Engineering references:

- `references/engineering/joints/gravity_seated_dovetails.md` - Downhill insertion, closed lower stops, single-owner major interfaces, and joint verification.
- `references/engineering/fasteners/m3_captive_nut_registration_seam_stations.md` - Captive-nut M3 tongue-and-receiver seam standard for split printable parts.
- `references/engineering/servo/designing-for-servos.md` - Servo selection, geometry, mounting, and validation guidance.
- `references/engineering/servo/working-with-servo-receivers.md` - Servo-receiver interfaces and integration guidance.
- `references/engineering/ten_inch_rack/README.md` - Versioned ten-inch-rack specification package, host overrides, provenance, and validation entrypoint.

All engineering references live under `references/engineering/`. Versioned source
packages are immutable and remain subordinate to this host policy.

Templates:

- `templates/task_execution_plan.md` - Required plan shape and checklist syntax.
- `templates/change_plan.md` - Proposal and approval summary.
- `templates/submodule_update_synthesis_report.md` - Three-way framework update decisions.
- `templates/daily_journal_entry.md` - Journal ownership and checkpoint fields.
- `templates/downtime_report.md` - Report-only maintenance findings.
- `templates/assembly_contract.json` - Starting hierarchy, interface, view, and geometry-export contract for multipart CAD.
- `templates/assembly_review_record.md` - Findings-first, provenance-bound multipart review record.

## 8. Project Organization

Keep the documented repository layout synchronized with `README.md`:

- `agentic-pipelines/`: pinned upstream Agentic Pipelines submodule at the
  host-authoritative `./agentic-pipelines` path.
- `plans/future|current|past/`: host-owned task plans and indexes.
- `journal/`: host-owned daily checkpoint records.
- `downtime/reports/pending|reviewed/`: optional maintenance reports.
- `playbooks/`, `templates/`: host-managed workflows and templates.
- `references/`: operational guidance and engineering material namespaced under `references/engineering/`.
- `scripts/`: automation, including CAD tools.
- `designs/`: committed OpenSCAD source and configs.
  - `designs/solarpunk_intelligence_hub/firmware/` is a separate Git submodule
    for the [Pi runtime and builder guide](https://github.com/cjtrowbridge/solarpunk-greenhouse-intelligence).
    Publish the firmware commit before publishing a host pointer to it.
    This is independent of the upstream framework submodule.
- `output/`: generated current/scratch outputs.
- `revisions/`: generated numbered snapshots.
- `docs/`: supplemental artifacts, including `docs/solarpunk_series.md`, the
  canonical source of truth for all `solarpunk_*` designs.

Design navigation: `designs/6u_cyberdeck/README.md` describes the standalone
four-quadrant 6U case with an internal rear-center bridge and a two-piece lower-4U
control cover. Its mutable `rev_0003` candidate is governed by the case plan
`plans/current/2026-10-04-11-35-16_create-6u-cyberdeck.md` and cover plan
`plans/current/2026-10-18-23-59-27_6u-cyberdeck-4u-control-cover.md`; physical coupon,
calibration and slicer evidence are required before immutable publication.

Design-series canonical: every design whose directory prefix is `solarpunk_`
must link to `docs/solarpunk_series.md` from its design README. That document
is the single source of truth for series-level decisions and for the details of
every member design; design-scoped docs must not conflict with it.

Artifact directory names are fixed:

- `output/<design>/` is the only mutable artifact destination. It contains
  printable parts, combined assemblies, review renders, sections, probes,
  coupons, manifests, and managed staging while a command is active.
- `revisions/<design>/rev_000N/` is the only numbered revision destination.
- Never create `output/<design>_rev_000N/` or another ad hoc artifact directory.
- Managed staging or probe source must remain under `output/<design>/` and be
  removed before success. A completed output must be flat and contain no
  directories or `.scad` files.
- Generated artifacts in `output/` and `revisions/` MUST be committed and pushed;
  the remote artifact set is the project deliverable (user directive, 2026-09-14).

For multi-part designs with `designs/<design>/parts.json`, use
`scripts/scad_build_all.py`. A directory is not a complete/current build unless
its `build_manifest.json` passes `--audit-only`.

The VS Code launch task "Rebuild stale CAD designs" runs
`python scripts/rebuild_stale_designs.py --all`, the governed automatic build
pipeline. Use it to rebuild updated designs; do not hand-run OpenSCAD or
otherwise chase build/verification details. It rebuilds and audits only
multi-part designs (those with `designs/<design>/parts.json`), and only while the
design tree is newer than the installed `output/<design>/build_manifest.json`. Its
config choice comes from that installed manifest's `config.path` (single-config
directory as fallback). Single-part designs (no `parts.json`) are outside its
scope and are built explicitly with
`scripts/scad_build.py --design <design> --config <config>`.

New or geometry-modified multipart designs must also declare
`designs/<design>/assembly.json`, pass
`scripts/validate_cad_assembly_contract.py`, and produce a reviewed
`output/<design>/assembly_review_manifest.json`. The product
assembly and its logical subassemblies are distinct from printable leaf parts.
Every architecture-affecting change invalidates the prior assembly review.
Untouched legacy multipart designs must be labeled `legacy_assembly_unverified`
until migrated through an approved plan.

At every blockout, detail, or release review gate, run the normal complete
manifest pipeline first: build and atomically install `output/<design>/`, pass
`scad_build_all.py --audit-only`, and review the exact installed STL and PNG
artifacts. Only then generate the supplementary assembly review into that same
design output directory, which must
record and audit the current `build_manifest.json` hash and every authoritative
STL hash. A source-only render, dry run, or preview created before the complete
build is diagnostic evidence only and can never satisfy an
artifact, assembly, approval, or completion gate.

## 9. Logging and Debugging

Favor scripts that print explicit executable paths, inputs, and outputs. New
automation must emit enough context to diagnose path, config, and artifact issues.

## 10. Structural CAD Governance

These rules apply unless a design documents stricter requirements:

- Define `minimum_wall_thickness` explicitly.
- Define `minimum_structural_overlap` explicitly and require it to be at least
  `minimum_wall_thickness`.
- Every structural join needs positive-volume intersection with at least the
  named minimum overlap. Coplanar faces, shared edges, tangent contact, visual
  proximity, and numerical epsilon overlaps are not structural joins.
- Structural overlap must continue across the full seam and survive subsequent
  `difference()` operations.
- The remaining load path or throat at a join must not be thinner than
  `minimum_wall_thickness`.
- No internal edge, rim, rail, flange, web, bridge, land, or material strip may
  be narrower than `minimum_wall_thickness`.
- Material between a void and an exterior edge, or between two voids, must meet
  the minimum thickness by the shortest path through solid material.
- Fastener holes, recesses, chamfers, and other subtractions must preserve the
  minimum internal edge margin.
- For multiple cuts in one structural member, inventory every pair whose projected
  bounds approach or overlap and assert each post-subtraction ligament. Outer-edge
  checks alone are insufficient.
- Every spanning rail, web, flange, bridge, frame member, or panel must declare
  support endpoints and connection types. Require two verified supports or an
  explicit verified cantilever load case. Coplanar ends at a part seam fail.
- Use named dimensions and `assert()` statements. Do not rely on coordinates that
  merely appear to meet.
- A successful render or manifold STL does not prove structural overlap. Perform
  required sectional and connectivity checks.
- Identify intentionally separate parts and decorative disconnected geometry.
  Unexpected disconnected shells fail verification.
- Do not call a design print-ready or fabrication-ready until verification is
  documented for the exact revision/config.
- Treat pre-governance designs as structurally unverified until audited.

## 11. Artifact Governance

- A part manifest is authoritative for exported part names and completeness.
- Complete builds stage only inside `output/<design>/`, validate before
  promotion, and remove staging on success or failure.
- The final flat output must equal the union of every declared printable and
  assembly artifact plus their manifests; no other file or directory is allowed.
- Reject missing, unexpected, duplicate, stale, or hash-mismatched artifacts.
- Record config, parts-manifest, OpenSCAD source-tree, Git, and artifact hashes in
  `build_manifest.json`.
- Numbered revisions are immutable; geometry or config changes require a new one.
- Revision-like filenames are not provenance. A passing manifest audit is.
- Single-part builds are partial and must not be represented as complete outputs.
- Artifact review order is mandatory: complete build, installed-output audit,
  review of the installed artifacts, then artifact-bound assembly review.

## 12. Completion Summary Requirements

Every final task summary must include:

- Active plan path and checklist/lifecycle changes, or `not applicable`.
- Structural joins: `passed`, `failed`, `unverified`, or `not applicable`.
- Minimum internal edge/material width: the same status vocabulary.
- Exact revision/config reviewed when CAD geometry changed.

When CAD artifacts were built, also report:

- Build scope: single part or complete manifest.
- Exact destination.
- Expected and actual STL/PNG counts.
- Artifact audit result.
- Config and source provenance result.
