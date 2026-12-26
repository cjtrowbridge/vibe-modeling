# Solarpunk intelligence hub

See the [initial Pi design and wiring reference](https://github.com/cjtrowbridge/solarpunk-greenhouse-intelligence/blob/547c5e0726f7bff524fc73334db5762bad13df21/README.md),
[front](front.jpg), [side](side.jpg), [LCD backpack](screen.jpg)
and [Pi header](../../docs/pi-pinout.png). The firmware submodule contains a
prototype. The installer, LCD companion, dashboard and telemetry endpoint
are proposed features.

[Series specification and verification record](../../docs/solarpunk_series.md#6-design-solarpunk_intelligence_hub)

Print [the rev_0004 plate](../../output/solarpunk_intelligence_hub/solarpunk_intelligence_hub_rev_0004.stl)
in millimeters as exported, flat face down and recesses up. Turn it over about
the vertical axis for installation. The [front view](../../output/solarpunk_intelligence_hub/product_assembly_front.png)
shows component placement. The second STL is a reference mockup only.

The mutable candidate uses `configs/rev_0004.json`. The main entry point
routes the three earlier relay configurations to `src/legacy/`. The original
sketch in `src/mockups/` remains outside the build.

Check screw and strap protrusion with a straightedge before hanging. Verify
board underside clearance, cable access and flatness on a physical print.
