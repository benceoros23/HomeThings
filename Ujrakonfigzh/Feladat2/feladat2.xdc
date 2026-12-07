## A fejlesztokartya pontos tipusa es a kartyakiosztas alapjan kell kitolteni.
## Pelda szintaxis:
## set_property PACKAGE_PIN <PIN> [get_ports {clk}]
## set_property IOSTANDARD LVCMOS33 [get_ports {clk}]
## set_property PACKAGE_PIN <PIN> [get_ports {SW[0]}]
## set_property IOSTANDARD LVCMOS33 [get_ports {SW[0]}]
## set_property PACKAGE_PIN <PIN> [get_ports {LED[0]}]
## set_property IOSTANDARD LVCMOS33 [get_ports {LED[0]}]
## set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets clk]
## create_clock -period 10.000 [get_ports clk]
