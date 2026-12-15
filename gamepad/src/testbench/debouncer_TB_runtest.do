setactivelib -work
#Compiling UUT module design files
comp -include $dsn\src\src\debouncer.v
comp -include "$dsn\src\TestBench\debouncer_TB.v"
asim +access +r debouncer_TB

wave
wave -noreg CLK
wave -noreg RST
wave -noreg IN
wave -noreg OUT

run

#End simulation macro
