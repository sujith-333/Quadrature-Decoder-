## ============================================================
## ZedBoard Zynq-7000 (XC7Z020-CLG484)
## Constraints for quad.v
## ============================================================

## -------------------------------
## CLOCK INPUT (100 MHz)
## -------------------------------
set_property PACKAGE_PIN Y9 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk -waveform {0 5} [get_ports clk]

## -------------------------------
## RESET BUTTON (BTN0)
## -------------------------------
set_property PACKAGE_PIN T18 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

## -------------------------------
## QUADRATURE INPUTS (SW0-SW1)
## -------------------------------
set_property PACKAGE_PIN H17 [get_ports quadA]   ;# SW0
set_property IOSTANDARD LVCMOS33 [get_ports quadA]

set_property PACKAGE_PIN M15 [get_ports quadB]   ;# SW1
set_property IOSTANDARD LVCMOS33 [get_ports quadB]

## -------------------------------
## COUNT OUTPUTS (8-bit ? LEDs)
## -------------------------------
set_property PACKAGE_PIN T22 [get_ports {count[0]}]  ;# LD0
set_property PACKAGE_PIN T21 [get_ports {count[1]}]  ;# LD1
set_property PACKAGE_PIN U22 [get_ports {count[2]}]  ;# LD2
set_property PACKAGE_PIN U21 [get_ports {count[3]}]  ;# LD3
set_property PACKAGE_PIN V22 [get_ports {count[4]}]  ;# LD4
set_property PACKAGE_PIN W22 [get_ports {count[5]}]  ;# LD5
set_property PACKAGE_PIN U19 [get_ports {count[6]}]  ;# LD6
set_property PACKAGE_PIN U14 [get_ports {count[7]}]  ;# LD7
set_property IOSTANDARD LVCMOS33 [get_ports {count[*]}]

bit streams