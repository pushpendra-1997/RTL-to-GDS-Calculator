read_liberty libs/NangateOpenCellLibrary_typical.lib

read_verilog reports/calculator_nangate_netlist.v

link_design calculator

read_sdc constraints/calculator.sdc

puts "\n========== SETUP REPORT =========="
report_checks -path_delay max

puts "\n========== HOLD REPORT =========="
report_checks -path_delay min

puts "\n========== WNS =========="
report_wns

puts "\n========== TNS =========="
report_tns

