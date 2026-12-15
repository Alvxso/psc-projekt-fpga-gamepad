setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\ff2.v
comp -include "$dsn\src\TestBench\ff2_TB.v"
asim +access +r ff2_TB

wave
wave -noreg CLK
wave -noreg RST
wave -noreg D
wave -noreg Q

run

#End simulation macro
