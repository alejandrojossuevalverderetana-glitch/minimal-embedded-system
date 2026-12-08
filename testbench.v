`include "cpu.v"
`include "ram.v"
`include "rom.v"
`include "probador.v"

module testbench;

    initial begin
        $dumpfile("resultados.vcd");
        $dumpvars(-1, testbench);
    end

    wire [3:0] OPCODE;
    wire A_B_select;
    wire [7:0] OP_ADDR;
    wire [11:0] PROG_ADDR;
    wire [7:0] MEM_WRITE_DATA;
    wire [7:0] MEM_READ_DATA;
    wire [11:0] MEM_ADDR;
    wire MEM_CONTROL;
    wire EQUAL;

    wire CLK;
    wire RST;

    rom ROM(
        .PROG_ADDR(PROG_ADDR),
        .OPCODE(OPCODE),
        .A_B_select(A_B_select),
        .OP_ADDR(OP_ADDR)
    );

    cpu CPU(
        .OPCODE(OPCODE),
        .A_B_select(A_B_select),
        .OP_ADDR(OP_ADDR),
        .PROG_ADDR(PROG_ADDR),
        .MEM_WRITE_DATA(MEM_WRITE_DATA),
        .MEM_READ_DATA(MEM_READ_DATA),
        .MEM_ADDR(MEM_ADDR),
        .MEM_CONTROL(MEM_CONTROL),
        .EQUAL(EQUAL),
        .CLK(CLK),
        .RST(RST)
    );

    ram RAM(
        .MEM_CONTROL(MEM_CONTROL),
        .MEM_ADDR(MEM_ADDR),
        .MEM_WRITE_DATA(MEM_WRITE_DATA),
        .MEM_READ_DATA(MEM_READ_DATA)
    );

    probador PROBADOR(
        .clock(CLK),
        .reset(RST),
        .EQUAL(EQUAL)
    );

endmodule
