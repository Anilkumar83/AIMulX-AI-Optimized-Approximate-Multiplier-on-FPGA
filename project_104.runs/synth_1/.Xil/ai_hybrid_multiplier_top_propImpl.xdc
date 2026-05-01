set_property SRC_FILE_INFO {cfile:{C:/Users/ANIL KUMAR/project_104/project_104.srcs/constrs_1/new/constraints.xdc} rfile:../../../project_104.srcs/constrs_1/new/constraints.xdc id:1} [current_design]
set_property src_info {type:XDC file:1 line:7 export:INPUT save:INPUT read:READ} [current_design]
set_clock_uncertainty 0.1 [get_clocks clk]
set_property src_info {type:XDC file:1 line:13 export:INPUT save:INPUT read:READ} [current_design]
set inputs  [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]
set_property src_info {type:XDC file:1 line:17 export:INPUT save:INPUT read:READ} [current_design]
set_input_delay  1.0 -clock clk $inputs
set_property src_info {type:XDC file:1 line:24 export:INPUT save:INPUT read:READ} [current_design]
set_switching_activity -toggle_rate 0.12 -static_probability 0.5 $inputs
set_property src_info {type:XDC file:1 line:25 export:INPUT save:INPUT read:READ} [current_design]
set_switching_activity -toggle_rate 0.12 -static_probability 0.5 [all_outputs]
set_property src_info {type:XDC file:1 line:28 export:INPUT save:INPUT read:READ} [current_design]
set_switching_activity -toggle_rate 0.5 -static_probability 0.5 [get_ports clk]
