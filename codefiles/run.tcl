# ============================================================
# Synthesis Script for ALU Design
# ============================================================

# Set library search path
set_db init_lib_search_path /home/install/FOUNDRY/digital/90nm/dig/lib/

# Load the standard cell library
set_db library slow.lib

# ============================================================
# Read design files
# ============================================================

# Read the ALU RTL file
read_hdl {./decoder.v}

# Elaborate the top-level module (your ALU)
elaborate quad

# Read constraints (SDC)
read_sdc ./constraints.sdc

# ============================================================
# Synthesis effort settings
# ============================================================
set_db syn_generic_effort medium
set_db syn_map_effort medium
set_db syn_opt_effort medium

# ============================================================
# Run synthesis steps
# ============================================================
syn_generic
syn_map
syn_opt

# ============================================================
# Write out the synthesized design
# ============================================================
write_hdl > decoder_netlist.v
write_sdc > decoder_output.sdc

# ============================================================
# Generate reports
# ============================================================
report timing > decoder_timing.rpt
report power  > decoder_power.rpt
report area   > decoder_area.rpt
report gates  > decoder_gates.rpt

# ============================================================
# Optional: Launch GUI for inspection
# ============================================================
gui_show

