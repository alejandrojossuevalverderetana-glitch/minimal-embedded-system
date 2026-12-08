 module probador (
    clock,
    reset,
    EQUAL
);

    output reg clock, reset;
    input wire EQUAL;

    initial begin

        clock = 0;
	reset =0;
	#5
	reset =1;
	#5
	

        reset = 0;

        // ========================================================
        // INICIALIZACIÓN DE LA MEMORIA RAM
        // ========================================================

        testbench.RAM.memoria[0] = 8'd8;
        testbench.RAM.memoria[1] = 8'd0;
        testbench.RAM.memoria[2] = 8'd8;
        testbench.RAM.memoria[3] = 8'd2;
	testbench.RAM.memoria[5] = 8'd2;
	testbench.RAM.memoria[10]= 8'd3;


        // ========================================================
        // PRUEBA 1
        // Programa del enunciado
        // ========================================================

        // Cargar el programa en la ROM

        testbench.ROM.memoria[0] = {4'b0011, 1'b0, 8'd5};   // LOAD A, RAM[5]
        testbench.ROM.memoria[1] = {4'b0011, 1'b1, 8'd10};  // LOAD B, RAM[10]
        testbench.ROM.memoria[2] = {4'b1001, 1'b0, 8'd0};   // ADD A+B -> B
        testbench.ROM.memoria[3] = {4'b0100, 1'b0, 8'd15};  // STORE A, RAM[15]
        testbench.ROM.memoria[4] = {4'b0100, 1'b1, 8'd20};  // STORE B, RAM[20]
        testbench.ROM.memoria[5] = {4'b0011, 1'b0, 8'd20};  // LOAD A, RAM[20]
        testbench.ROM.memoria[6] = {4'b0011, 1'b1, 8'd25};  // LOAD B, RAM[25]
        testbench.ROM.memoria[7] = {4'b0101, 1'b0, 8'd0};   // EQUAL

        #10;
        reset = 1;

        // Reset en FIN
        wait(testbench.CPU.estado == 5'b00001);
        reset = 0;


        // ========================================================
        // PRUEBA 2
        // SUB + ADD
        // ========================================================

        #20;

        // Cargar el programa en la ROM

        testbench.ROM.memoria[0] = {4'b0011, 1'b0, 8'd0};   // LOAD A = 8
        testbench.ROM.memoria[1] = {4'b0011, 1'b1, 8'd3};   // LOAD B = 2
        testbench.ROM.memoria[2] = {4'b1010, 1'b0, 8'd0};   // SUB A-B -> B
        testbench.ROM.memoria[3] = {4'b1001, 1'b0, 8'd0};   // ADD A+B -> B

        #10;
        reset = 1;

        // Reset en LEER_ROM
        wait(testbench.CPU.estado == 5'b10000);
        reset = 0;


        // ========================================================
        // PRUEBA 3
        // RESET EN EJECUTAR
        // ========================================================

        #20;

        // Cargar el programa en la ROM

        testbench.ROM.memoria[0] = {4'b0011, 1'b0, 8'd0};   // LOAD A = 8
        testbench.ROM.memoria[1] = {4'b1001, 1'b0, 8'd0};   // ADD A+B -> B

        #10;
        reset = 1;

        // Reset en EJECUTAR
        wait(testbench.CPU.estado == 5'b01000);
        reset = 0;


        // ========================================================
        // PRUEBA 4
        // RESET EN LEER_RAM
        // ========================================================

        #20;

        // Cargar el programa en la ROM

        testbench.ROM.memoria[0] = {4'b0011, 1'b0, 8'd0};   // LOAD A = 8

        #10;
        reset = 1;

        // Reset en LEER_RAM
        wait(testbench.CPU.estado == 5'b00100);
        reset = 0;


        // ========================================================
        // PRUEBA 5
        // RESET EN ESCRIBIR_RAM
        // ========================================================

        #20;

        // Cargar el programa en la ROM

        testbench.ROM.memoria[0] = {4'b0011, 1'b0, 8'd0};   // LOAD A = 8
        testbench.ROM.memoria[1] = {4'b0100, 1'b0, 8'd1};   // STORE A, RAM[1]

        #10;
        reset = 1;

        // Reset en ESCRIBIR_RAM
        wait(testbench.CPU.estado == 5'b00010);
        reset = 0;


        // ========================================================
        // PRUEBA 6
        // RESET EN LEER_RAM Y CONTINUACIÓN
        // ========================================================

        #20;

        // Cargar el programa en la ROM

        testbench.ROM.memoria[0] = {4'b0011, 1'b0, 8'd0};   // LOAD A = 8
        testbench.ROM.memoria[1] = {4'b1001, 1'b0, 8'd0};   // ADD A+B -> B

        #10;
        reset = 1;

        // Reset en LEER_RAM
        wait(testbench.CPU.estado == 5'b00100);
        reset = 0;


        // ========================================================
        // PRUEBA 7
        // ADD
        // A = 8
        // B = 2
        // Resultado esperado: B = 10
        // ========================================================

        #20;

        // Cargar el programa en la ROM

        testbench.ROM.memoria[0] = {4'b0011, 1'b0, 8'd0};   // LOAD A = 8
        testbench.ROM.memoria[1] = {4'b0011, 1'b1, 8'd3};   // LOAD B = 2
        testbench.ROM.memoria[2] = {4'b1001, 1'b0, 8'd0};   // ADD -> B = 10
        testbench.ROM.memoria[3] = {4'b0101, 1'b0, 8'd0};   // EQUAL

        #10;
        reset = 1;

        // Reset en FIN
        wait(testbench.CPU.estado == 5'b00001);
        reset = 0;


        // ========================================================
        // PRUEBA 8
        // SUB
        // A = 8
        // B = 2
        // Resultado esperado: B = 6
        // ========================================================

        #20;

        // Cargar el programa en la ROM

        testbench.ROM.memoria[0] = {4'b0011, 1'b0, 8'd0};   // LOAD A = 8
        testbench.ROM.memoria[1] = {4'b0011, 1'b1, 8'd3};   // LOAD B = 2
        testbench.ROM.memoria[2] = {4'b1010, 1'b0, 8'd0};   // SUB -> B = 6
        testbench.ROM.memoria[3] = {4'b0101, 1'b0, 8'd0};   // EQUAL

        #10;
        reset = 1;

        // Reset en FIN
        wait(testbench.CPU.estado == 5'b00001);
        reset = 0;


        // ========================================================
        // PRUEBA 9
        // EQUAL
        // A = 8
        // B = 8
        // Resultado esperado: EQUAL = 1
        // ========================================================

        #20;

        // Cargar el programa en la ROM

        testbench.ROM.memoria[0] = {4'b0011, 1'b0, 8'd0};   // LOAD A = 8
        testbench.ROM.memoria[1] = {4'b0011, 1'b1, 8'd2};   // LOAD B = 8
        testbench.ROM.memoria[2] = {4'b0101, 1'b0, 8'd0};   // EQUAL

        #10;
        reset = 1;

        // Reset en FIN
        wait(testbench.CPU.estado == 5'b00001);
        reset = 0;


        // ========================================================
        // PRUEBA 10
        // OR
        // A = 8  = 00001000
        // B = 2  = 00000010
        // Resultado esperado: B = 10 = 00001010
        // ========================================================

        #20;

        // Cargar el programa en la ROM

        testbench.ROM.memoria[0] = {4'b0011, 1'b0, 8'd0};   // LOAD A = 8
        testbench.ROM.memoria[1] = {4'b0011, 1'b1, 8'd3};   // LOAD B = 2
        testbench.ROM.memoria[2] = {4'b0001, 1'b0, 8'd0};   // OR -> B = 10
        testbench.ROM.memoria[3] = {4'b0101, 1'b0, 8'd0};   // EQUAL

        #10;
        reset = 1;

        // Reset en FIN
        wait(testbench.CPU.estado == 5'b00001);
        reset = 0;


        // ========================================================
        // PRUEBA 11
        // AND
        // A = 8  = 00001000
        // B = 2  = 00000010
        // Resultado esperado: B = 0
        // ========================================================

        #20;

        // Cargar el programa en la ROM

        testbench.ROM.memoria[0] = {4'b0011, 1'b0, 8'd0};   // LOAD A = 8
        testbench.ROM.memoria[1] = {4'b0011, 1'b1, 8'd3};   // LOAD B = 2
        testbench.ROM.memoria[2] = {4'b0010, 1'b0, 8'd0};   // AND -> B = 0
        testbench.ROM.memoria[3] = {4'b0101, 1'b0, 8'd0};   // EQUAL

        #10;
        reset = 1;

        // Reset en FIN
        wait(testbench.CPU.estado == 5'b00001);
        reset = 0;

        #20;

        $finish;

    end


    // ============================================================
    // RELOJ
    // ============================================================

    always begin
        #5 clock = !clock;
    end

endmodule
