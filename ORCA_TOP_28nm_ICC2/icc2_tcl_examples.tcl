# ORCA_TOP - ICC2 Tcl learning examples
#
# Illustrative learning snippets only; not a complete runnable flow.
# Syntax/options can vary by ICC2 release and project methodology.
# Run only in an authorized project environment and check the local
# command reference before using tool commands.

# Basic Tcl
set design_name "ORCA_TOP"
set target_freq_mhz 435
set stages {floorplan placement cts routing}

foreach stage $stages {
    puts "Reviewing stage: $stage"
}

# Example ICC2 report commands (confirm version-specific syntax):
# report_clocks
# report_timing
# report_constraints

# Save a checkpoint only after confirming the active block/workspace:
# save_block

# Good practices:
# - Check collections before operating on them.
# - Use explicit input/output paths.
# - Log important steps and errors.
# - Do not overwrite a known-good checkpoint unintentionally.
# - Verify command syntax against your installed ICC2 documentation.
