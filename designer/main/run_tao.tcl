set_device -family {PolarFireSoC} -die {MPFS095T} -speed {-1}
read_verilog -mode system_verilog {C:\Users\huydr\Downloads\BACKUP\BACKUP\hdl\buffer.v}
read_verilog -mode system_verilog {C:\Users\huydr\Downloads\BACKUP\BACKUP\hdl\clock_divider.v}
read_verilog -mode system_verilog {C:\Users\huydr\Downloads\BACKUP\BACKUP\hdl\jkff.v}
read_verilog -mode system_verilog {C:\Users\huydr\Downloads\BACKUP\BACKUP\hdl\rst1jkff.v}
read_verilog -mode system_verilog {C:\Users\huydr\Downloads\BACKUP\BACKUP\component\work\main\main.v}
set_top_level {main}
map_netlist
check_constraints {C:\Users\huydr\Downloads\BACKUP\BACKUP\constraint\synthesis_sdc_errors.log}
write_fdc {C:\Users\huydr\Downloads\BACKUP\BACKUP\designer\main\synthesis.fdc}
