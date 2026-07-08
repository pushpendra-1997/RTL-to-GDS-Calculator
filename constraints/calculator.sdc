create_clock -name clk -period 1.008 [get_ports clk]

set_clock_uncertainty 0.1 [get_clocks clk]

set_input_delay 0.5 -clock clk \
    [get_ports {A[*] B[*] OP[*] start}]

set_output_delay 0.5 -clock clk \
    [get_ports Result]

set_load 0.05 [get_ports Result]

set_input_transition 0.05 \
    [get_ports {A[*] B[*] OP[*] start}]
















