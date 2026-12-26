# Solarpunk intelligence hub

[Build, wire and start the Pi monitor](https://github.com/cjtrowbridge/solarpunk-greenhouse-intelligence/blob/bd807e701efb639a130e5ebbcc9cfe2ac23e3a0e/README.md)
with the [front](front.jpg), [side](side.jpg), [LCD backpack](screen.jpg)
and [Pi header](../../docs/pi-pinout.png) references.
For the exact local guide and code, run this from the host repository root.

```sh
git submodule update --init -- designs/solarpunk_intelligence_hub/firmware
```

The [firmware checkout](firmware/) is independent of the CAD source. Use the
standalone installation path in the guide for its systemd service.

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
