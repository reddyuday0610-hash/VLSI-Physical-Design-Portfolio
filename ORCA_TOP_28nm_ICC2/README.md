# ORCA_TOP — 28 nm Physical Design Project (ICC2)

## Project snapshot

| Parameter | Details |
|---|---|
| Technology | 28 nm |
| Reported target frequency | 435 MHz |
| Design scale | ~52K standard-cell instances |
| Macros | 40 |
| Tool | Synopsys IC Compiler II (ICC2) |
| Context | VLSI Guru training project |

These are training-project details, not independently verified production-signoff claims.

## Project visual gallery

The following original SVGs are engineering concept illustrations based on the documented ASIC flow. They are not screenshots exported from ICC2.

### Floorplan and macro planning
![Floorplan architecture](diagrams/floorplan.svg)

### Power planning / PDN
![Power planning concept](diagrams/power-planning.svg)

### Standard-cell placement
![Placement concept](diagrams/placement.svg)

### Clock Tree Synthesis
![CTS concept](diagrams/cts.svg)

### Routing
![Routing concept](diagrams/routing.svg)

### Static Timing Analysis
![STA concept](diagrams/sta.svg)

## ASIC implementation flow

```mermaid
flowchart TD
 A[Netlist + SDC + Libraries] --> B[Floorplan]
 B --> C[Power Planning]
 C --> D[Placement]
 D --> E[Placement Optimization]
 E --> F[Clock Tree Synthesis]
 F --> G[Post-CTS Optimization]
 G --> H[Global Routing]
 H --> I[Detailed Routing]
 I --> J[Post-Route Optimization]
 J --> K[Timing / DRC / Connectivity Review]
 K --> L[GDSII Generation]
```

## Stage-by-stage technical explanation

### 1. Floorplanning
Define die/core dimensions and placement regions. Arrange macros, I/O and blockages while considering connectivity, pin access, routing channels and whitespace. Review utilization and early congestion risk.

### 2. Power planning
Create the power-delivery network using applicable power intent and technology rules. Review power connectivity, rings/straps/rails, vias, IR drop and electromigration (EM). Limits must come from the applicable technology and signoff methodology.

### 3. Placement
Place and legalize standard cells. Optimize timing, area and congestion. Review density, high-fanout nets, transition, capacitance and placement legality.

### 4. Clock Tree Synthesis
Build the clock distribution network from clock sources to sequential sinks. Review sink coverage, insertion delay, skew, transition, capacitance and clock-related physical violations.

### 5. Routing
Global routing estimates routing resources; detailed routing creates actual wires and vias while obeying design rules. Review congestion, opens, shorts, via connectivity and routing DRCs.

### 6. Timing and physical review
Analyze setup and hold paths under the correct modes, corners and constraints. Separate cell delay from net delay and investigate root cause before applying fixes.

### 7. GDSII
GDSII is a layout database handoff format. Generating it does not, by itself, prove all signoff checks passed.

## Constraints covered in training
Topics include clock definitions, input/output delays, input transitions, false paths and multicycle paths. Validate all constraints against the design specification; incorrect exceptions can hide real timing failures.

## Illustrative timing example (not an actual ORCA_TOP report)

| Item | Example |
|---|---:|
| Data arrival time | 1.82 ns |
| Data required time | 1.70 ns |
| Setup slack | -0.12 ns |

Negative setup slack means data arrives later than required in this example. Inspect startpoint, endpoint, clock path, cell/net delay, constraints and analysis corner before choosing a fix. Negative hold slack indicates data may arrive too early; hold remedies differ from setup remedies.

## Interview discussion points
1. Why floorplanning precedes placement.
2. How high utilization can increase congestion and hurt timing.
3. Why macro placement and pin access affect routing.
4. What CTS changes in the clock network.
5. Global routing versus detailed routing.
6. Setup and hold slack interpretation.
7. Why GDSII generation is not equivalent to signoff.

## Supporting files
- [Flow diagram](flow_diagram.md)
- [Report analysis guide](report_analysis.md)
- [ICC2 Tcl examples](icc2_tcl_examples.tcl)

## Confidentiality and accuracy
This documents a training project, not a production tape-out. Do not upload proprietary PDK files, technology files, libraries, licensed EDA databases, institute netlists or confidential reports. Share only material you are authorized to publish. The diagrams are conceptual illustrations; replace them with genuine, permission-cleared EDA screenshots when available.
