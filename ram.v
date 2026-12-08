module ram(
    MEM_CONTROL,
    MEM_ADDR,
    MEM_WRITE_DATA,
    MEM_READ_DATA
);
    input         MEM_CONTROL;
    input  [11:0] MEM_ADDR;
    input  [7:0]  MEM_WRITE_DATA;
    output reg [7:0]  MEM_READ_DATA;

    reg [7:0] memoria [0:25];


    // Escritura combinacional: el dato se escribe en el mismo ciclo
    always @(*) begin
        if (MEM_CONTROL)
            MEM_READ_DATA = memoria[MEM_ADDR];
        else
            memoria[MEM_ADDR] = MEM_WRITE_DATA;
    end

endmodule
