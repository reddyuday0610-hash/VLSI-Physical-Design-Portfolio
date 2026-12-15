# ORCA_TOP — Report Analysis Learning Guide

All numerical values in this guide are fabricated teaching examples, not actual ORCA_TOP results.

## Setup timing example

| Item | Value |
|---|---:|
| Data arrival time | 1.82 ns |
| Data required time | 1.70 ns |
| Slack | -0.12 ns |

Negative setup slack indicates a setup violation in this example.

**Investigation sequence**
1. Confirm startpoint, endpoint and path group.
2. Check clock definitions and path relationship.
3. Separate cell delay from net delay.
4. Review slew, load and fanout.
5. Check placement and routing contributions.
6. Evaluate a fix and re-run timing.

Possible directions include cell sizing, logic restructuring, buffering or placement/routing improvement. The appropriate fix depends on the path and constraints.

## Hold timing
A hold check ensures new data does not reach the capture register too soon after the active capture clock edge. Negative hold slack indicates a violation. Adding data-path delay or adjusting clock paths may be considered according to the methodology. Recheck setup after any hold fix.

## Congestion
Congestion occurs when routing demand exceeds available routing resources. Review congestion maps, macro channels, pin access, local density, high-fanout nets and layer availability. Validate any floorplan or placement change with fresh reports.

## DRC and connectivity
- **DRC:** checks layout geometry against applicable design rules.
- **Connectivity:** identifies opens, shorts or incomplete connections.
- **Via issues:** can indicate missing or illegal layer connections.

GDSII generation alone does not prove a clean design.

## Power integrity
- **IR drop:** voltage loss across the power-delivery network.
- **EM:** gradual metal damage associated with current density.

Use the applicable power-integrity reports and foundry limits. Do not invent pass/fail thresholds.

## Report review checklist
- [ ] Correct design, run directory and scenario
- [ ] Correct clocks and constraints
- [ ] Setup and hold reviewed
- [ ] Transition, capacitance and fanout reviewed
- [ ] Congestion reviewed
- [ ] DRC and connectivity reviewed
- [ ] Power-integrity checks reviewed where applicable
- [ ] Fixes re-verified

Interview tip: explain the problem, evidence, root-cause investigation, selected fix and verification. Do not claim a metric unless you can support it with an authorized report.