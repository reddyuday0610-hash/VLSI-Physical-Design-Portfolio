# Tcl Scripting for VLSI Physical Design

Tcl automates repetitive EDA workflows, queries design objects and processes reports.

## Core Tcl concepts

```tcl
set design_name "ORCA_TOP"
set target_freq_mhz 435
set stages {floorplan placement cts routing}

foreach stage $stages {
    puts "Reviewing stage: $stage"
}

proc print_stage {stage_name} {
    puts "Current stage: $stage_name"
}

print_stage "placement"
```

## File-writing example

```tcl
set report_file "timing_summary.txt"
set fp [open $report_file w]
puts $fp "Timing report summary placeholder"
close $fp
```

## EDA automation ideas
- Summarize timing paths and key metrics.
- Extract values from text reports.
- Compare stage-by-stage timing summaries.
- Check whether expected output files exist.
- Generate concise run summaries.

See [ORCA_TOP ICC2 Tcl examples](../ORCA_TOP_28nm_ICC2/icc2_tcl_examples.tcl).

Tool commands and options are version- and methodology-dependent. Validate examples in your own licensed EDA environment before describing them as tested.
