set_property PACKAGE_PIN W5 [get_ports CLK]
set_property IOSTANDARD LVCMOS33 [get_ports CLK]
create_clock -add -name sys_clk -period 10.000 -waveform {0 5} [get_ports CLK]


set_property PACKAGE_PIN U18 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]
set_property PULLDOWN true [get_ports reset]


set_property PACKAGE_PIN J1 [get_ports tilt]
set_property IOSTANDARD LVCMOS33 [get_ports tilt]
set_property PULLDOWN true [get_ports tilt]


set_property PACKAGE_PIN L2 [get_ports led]
set_property IOSTANDARD LVCMOS33 [get_ports led]


set_property PACKAGE_PIN J2 [get_ports buz]
set_property IOSTANDARD LVCMOS33 [get_ports buz]


set_property PACKAGE_PIN W7 [get_ports {ledss[0]}]
set_property PACKAGE_PIN W6 [get_ports {ledss[1]}]
set_property PACKAGE_PIN U8 [get_ports {ledss[2]}]
set_property PACKAGE_PIN V8 [get_ports {ledss[3]}]
set_property PACKAGE_PIN U5 [get_ports {ledss[4]}]
set_property PACKAGE_PIN V5 [get_ports {ledss[5]}]
set_property PACKAGE_PIN U7 [get_ports {ledss[6]}]

set_property IOSTANDARD LVCMOS33 [get_ports {ledss}]



set_property PACKAGE_PIN U2 [get_ports {an[0]}]
set_property PACKAGE_PIN U4 [get_ports {an[1]}]
set_property PACKAGE_PIN V4 [get_ports {an[2]}]
set_property PACKAGE_PIN W4 [get_ports {an[3]}]

set_property IOSTANDARD LVCMOS33 [get_ports {an}]

set_property PACKAGE_PIN A14 [get_ports lcd_rs]     ;
set_property IOSTANDARD LVCMOS33 [get_ports lcd_rs]

set_property PACKAGE_PIN A16 [get_ports lcd_en]     ;
set_property IOSTANDARD LVCMOS33 [get_ports lcd_en]

set_property PACKAGE_PIN B15 [get_ports {lcd_data[0]}] ;
set_property IOSTANDARD LVCMOS33 [get_ports {lcd_data[0]}]

set_property PACKAGE_PIN B16 [get_ports {lcd_data[1]}] ;
set_property IOSTANDARD LVCMOS33 [get_ports {lcd_data[1]}]

set_property PACKAGE_PIN A15 [get_ports {lcd_data[2]}] ;
set_property IOSTANDARD LVCMOS33 [get_ports {lcd_data[2]}]

set_property PACKAGE_PIN A17 [get_ports {lcd_data[3]}] ;
set_property IOSTANDARD LVCMOS33 [get_ports {lcd_data[3]}]

set_property PACKAGE_PIN C16 [get_ports servo]
set_property IOSTANDARD LVCMOS33 [get_ports servo]
