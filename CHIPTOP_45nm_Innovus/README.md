# CHIPTOP — 45 nm Physical Design (Innovus)

## Project overview

| Parameter | Details |
|---|---|
| Technology node | 45 nm |
| Reported target frequency | 200 MHz |
| Design scale | Approximately 67K cells |
| Macros | 48 |
| Tools | Cadence Innovus, PrimeTime, StarRC |
| Context | Physical Design training project |

## Flow and activities
1. Floorplanning
2. Power planning
3. Placement and optimization
4. Clock Tree Synthesis
5. Routing
6. Static Timing Analysis
7. Physical-design report review

## Technical flow

```mermaid
flowchart TD
 A[Netlist / LEF / Libraries / SDC] --> B[Floorplan and Macro Planning]
 B --> C[Power Delivery Network]
 C --> D[Placement and Optimization]
 D --> E[Clock Tree Synthesis]
 E --> F[Global and Detailed Routing]
 F --> G[Parasitic Extraction - StarRC]
 G --> H[Static Timing Analysis - PrimeTime]
 H --> I[Physical Verification and Review]
```

## Tool roles
- **Cadence Innovus:** physical implementation, placement, CTS and routing.
- **PrimeTime:** static timing analysis using timing constraints, libraries and parasitics.
- **StarRC:** parasitic extraction for interconnect resistance and capacitance.

The exact command sequence, corners, extraction setup and signoff criteria depend on the project flow and technology setup.

## Documentation checklist
- [ ] Add genuine floorplan screenshot with sensitive data removed.
- [ ] Add placement and congestion screenshots.
- [ ] Add CTS summary and clock-tree observations.
- [ ] Add routing and DRC summary.
- [ ] Add PrimeTime setup/hold report walkthrough.
- [ ] Add StarRC extraction context.

> This describes a training project. It does not imply production signoff or silicon tape-out. Publish only material you have permission to share. Do not upload licensed technology files, libraries, or confidential design databases.
