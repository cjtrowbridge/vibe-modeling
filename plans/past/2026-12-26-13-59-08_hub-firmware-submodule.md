---
plan_id: 2026-12-26-13-59-08_hub-firmware-submodule
title: Connect the greenhouse Pi firmware and hardware build guide
summary: Mount the firmware repository in the hub and document a reproducible hardware and Pi setup with pinned model links.
status: past
created_at: 2026-12-26-13-59-08
---

# Connect the greenhouse Pi firmware and hardware build guide

Key: `[ ]` pending task, `[x]` completed task, `[?]` needs validation, `[-]` closed task

Firmware main 5eec6b2 contains only a title. Host rev_0004 at 7bce99d and ancestor adfcf3b are local. Confirm publication and ownership of reference images before including them. Pi model, exact breakout variants and physical tests remain unconfirmed. No CAD edits.

- [x] 1. Prepare the integration.
  - [x] 1.1 Register https://github.com/cjtrowbridge/solarpunk-greenhouse-intelligence.git at designs/solarpunk_intelligence_hub/firmware in .gitmodules and initialize it.
  - [x] 1.2 Copy host LICENSE byte for byte to firmware/LICENSE.
  - [x] 1.3 Link host README.md, AGENTS.md layout, hub README.md and docs/solarpunk_series.md to the firmware. Include the three hub JPGs and docs/pi-pinout.png only if approved.
- [x] 2. Write firmware/README.md.
  - [x] 2.1 Link pinned rev_0004 STL, mockup, previews, CAD, provenance and approved photos. Cover BOM, tools, printing, hardware checks, assembly, protected installation and cable routing.
  - [x] 2.2 Specify physical and BCM pins, voltage domains, common ground, cable orientation, I²C LCD and BMP/BME280, PMS5003 UART, camera and optional safe Geiger pulse interface. Verify vendor references and document variant checks.
  - [x] 2.3 Include Pi OS setup, copyable component checks, expected output, combined operation, startup, troubleshooting and limitations. Include the approved runnable Pi starter and startup service with offline tests.
- [x] 3. Verify and checkpoint.
  - [x] 3.1 Verify license equality, links and pin mapping, validate example syntax and audit unchanged CAD manifests. Mark hardware-only checks unverified.
  - [x] 3.2 Record approved firmware commit and pin its exact SHA. Check submodule origin, index mode and clean checkout.
  - [x] 3.3 Update plan lifecycle, indexes and journal/2026-12-26.md. Review scoped diffs and commit only if approved.
  - [x] 3.4 If authorized, publish dependencies, firmware and host in dependency order. Verify GitHub links and fresh submodule checkout.

Approved including starter software, supplied reference images, local commits
and publication. Firmware bd807e7 adds hub.py, greenhouse@.service,
requirements.txt, test_hub.py and .gitignore alongside the guide and license.
Six simulated tests passed. Physical Pi operation and greenhouse conditions
remain unverified. Host CAD is unchanged at the audited rev_0004 geometry.
