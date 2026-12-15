# ORCA_TOP — 28 nm Physical Design (ICC2)

## Project Overview

| Parameter | Details |
|---|---|
| Technology node | 28 nm |
| Reported target frequency | 435 MHz |
| Design scale | Approximately 52K standard-cell instances |
| Macros | 40 |
| Implementation tool | Synopsys IC Compiler II (ICC2) |

## Flow

1. Floorplan and macro placement
2. Power planning
3. Standard-cell placement and optimization
4. Clock Tree Synthesis (CTS)
5. Global routing and detailed routing
6. Timing review and optimization
7. Physical verification review and GDSII generation flow

## Constraints and Analysis Topics

Training work included SDC concepts such as clock definitions, input/output delays and transitions, false paths and multicycle paths. Timing review covered setup and hold checks, including the impact of on-chip variation assumptions.

## Documentation To Add

- Authorized floorplan and placement screenshots
- Anonymized timing and congestion report examples
- Notes describing optimization decisions
- Tcl commands personally written and verified

> This is documentation of a training project, not a claim of production tape-out. Do not upload proprietary libraries, foundry files, licensed tool data, source netlists or institute-confidential reports.