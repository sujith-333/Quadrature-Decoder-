# ####################################################################

#  Created by Genus(TM) Synthesis Solution 20.11-s111_1 on Wed Nov 05 14:50:45 IST 2025

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design quad

create_clock -name "clk" -period 10.0 -waveform {0.0 5.0} [get_ports clk]
set_load -pin_load 0.1 [get_ports {count[7]}]
set_load -pin_load 0.1 [get_ports {count[6]}]
set_load -pin_load 0.1 [get_ports {count[5]}]
set_load -pin_load 0.1 [get_ports {count[4]}]
set_load -pin_load 0.1 [get_ports {count[3]}]
set_load -pin_load 0.1 [get_ports {count[2]}]
set_load -pin_load 0.1 [get_ports {count[1]}]
set_load -pin_load 0.1 [get_ports {count[0]}]
set_clock_gating_check -setup 0.0 
set_drive 1.0 [get_ports clk]
set_drive 1.0 [get_ports reset]
set_drive 1.0 [get_ports quadA]
set_drive 1.0 [get_ports quadB]
set_wire_load_mode "enclosed"
