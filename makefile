tarea: testbench.v cpu.ys #Archivos requeridos
	yosys -s cpu.ys
	#Corre sintesis
	iverilog -o salida testbench.v #Corre Icarus
	vvp salida #Corre la simulación
	gtkwave resultados.vcd #Abre las formas de onda