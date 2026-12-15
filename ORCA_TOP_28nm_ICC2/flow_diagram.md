# ORCA_TOP Physical Design Flow

```mermaid
flowchart TD
 A[Netlist + SDC + Libraries] --> B[Floorplan]
 B --> C[Macro and I/O Planning]
 C --> D[Power Network Planning]
 D --> E[Placement]
 E --> F[Placement Optimization]
 F --> G[Clock Tree Synthesis]
 G --> H[Post-CTS Optimization]
 H --> I[Global Routing]
 I --> J[Detailed Routing]
 J --> K[Post-Route Optimization]
 K --> L[Timing / DRC / Connectivity Review]
 L --> M[GDSII]
```

| Stage | Objective |
|---|---|
| Floorplan | Establish core, die, macro and I/O arrangement |
| Power planning | Build a robust power-delivery structure |
| Placement | Place standard cells legally and efficiently |
| CTS | Distribute clocks to sequential elements |
| Routing | Connect nets using metal and vias |
| Post-route checks | Review timing, physical rules and connectivity |
| GDSII | Export the layout database |

A flow diagram describes the sequence, not proof that every check passed. Actual completion depends on reports, constraints, technology rules and signoff criteria.