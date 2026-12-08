module rom(
    PROG_ADDR,
    OPCODE,
    A_B_select,
    OP_ADDR
);
    input  [11:0] PROG_ADDR;
    output reg [3:0]  OPCODE;
    output reg        A_B_select;
    output reg [7:0]  OP_ADDR;

    // Cada palabra: {OPCODE[3:0], A_B_select, OP_ADDR[7:0]} = 13 bits
    reg [12:0] memoria [0:4095];

    always @(*) begin
        // Lectura combinacional: el dato está disponible en el mismo ciclo
        OPCODE     = memoria[PROG_ADDR][12:9];
        A_B_select = memoria[PROG_ADDR][8];
        OP_ADDR    = memoria[PROG_ADDR][7:0];
    end

endmodule
