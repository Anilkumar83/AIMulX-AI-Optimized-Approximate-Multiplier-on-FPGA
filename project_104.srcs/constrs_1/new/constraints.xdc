# =========================================================
# 🔷 CLOCK CONSTRAINT (FINAL → 100 MHz)
# =========================================================
create_clock -name clk -period 10.000 [get_ports clk]

# Add small uncertainty for realistic margin
set_clock_uncertainty 0.1 [get_clocks clk]

# =========================================================
# 🔷 INPUT / OUTPUT DELAYS (CLEAN)
# =========================================================
# Remove clk and reset from generic inputs
set inputs  [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]
set outputs [all_outputs]

# Apply delays
set_input_delay  1.0 -clock clk $inputs
set_output_delay 1.0 -clock clk $outputs

# =========================================================
# 🔷 SWITCHING ACTIVITY (FOR POWER REPORT)
# =========================================================
# Realistic toggle rates
set_switching_activity -toggle_rate 0.12 -static_probability 0.5 $inputs
set_switching_activity -toggle_rate 0.12 -static_probability 0.5 $outputs

# Clock switching activity
set_switching_activity -toggle_rate 0.5 -static_probability 0.5 [get_ports clk]

# =========================================================
# 🔷 RESET FALSE PATH (CORRECT)
# =========================================================
set_false_path -from [get_ports rst_n]

# =========================================================
# 🔷 I/O STANDARD (FIX DRC)
# =========================================================
set_property IOSTANDARD LVCMOS33 [get_ports *]

# =========================================================
# 🔷 CONFIG VOLTAGE (REQUIRED)
# =========================================================
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]