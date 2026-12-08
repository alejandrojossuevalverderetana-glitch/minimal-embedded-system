module cpu(
    OPCODE,
    A_B_select,
    OP_ADDR,
    PROG_ADDR,
    MEM_WRITE_DATA,
    MEM_READ_DATA,
    MEM_ADDR,
    MEM_CONTROL,
    EQUAL,
    CLK,
    RST
);
    input [3:0] OPCODE;
    input A_B_select, CLK, RST;
    input [7:0] OP_ADDR;
    output reg [11:0] PROG_ADDR, MEM_ADDR;
    output reg MEM_CONTROL, EQUAL;
    output reg [7:0] MEM_WRITE_DATA;
    input [7:0] MEM_READ_DATA;
    reg [7:0] A, B; 
    reg [4:0] estado, proximo_estado;

    // ESTADOS
    localparam LEER_ROM     = 5'b10000;
    localparam EJECUTAR     = 5'b01000;
    localparam LEER_RAM     = 5'b00100;
    localparam ESCRIBIR_RAM = 5'b00010;
    localparam FIN          = 5'b00001;
    // OPCODES
    localparam ADD          = 4'b1001;
    localparam SUB          = 4'b1010;
    localparam AND          = 4'b0010;
    localparam OR           = 4'b0001;
    localparam EQUAL_OP     = 4'b0101;
    localparam LOAD         = 4'b0011;
    localparam STORE        = 4'b0100;

    //Definir lógica secuencial
    always @(posedge CLK) begin
        if (!RST) begin
            estado         <= LEER_ROM;
            PROG_ADDR      <= 12'b0;
            A              <= 8'b0;
            B              <= 8'b0;
            EQUAL          <= 1'b0;
            MEM_CONTROL    <= 1'b0;
            MEM_ADDR       <= 12'b0;
            MEM_WRITE_DATA <= 8'b0;
        end
        else begin
            estado <= proximo_estado;
            case (estado)
                LEER_ROM: begin
                    if (!(OPCODE==1||OPCODE==2||OPCODE==3||OPCODE==4||OPCODE==5||OPCODE==9||OPCODE==10))
                        PROG_ADDR <= PROG_ADDR + 1;
                end
                EJECUTAR: begin
                    case (OPCODE)
                        ADD: begin
                            B <= A + B; 
                            end
                        SUB: begin 
                            B <= A - B; 
                            end
                        AND: begin 
                            B <= A & B; 
                        end 
                        OR: begin 
                            B <= A | B; 
                            end 
                        EQUAL_OP: EQUAL <= (A == B);
                        LOAD: begin 
                            MEM_ADDR <= {4'b0,OP_ADDR}; 
                            MEM_CONTROL <= 1'b1; 
                            end 
                        STORE: begin
                            MEM_ADDR <= {4'b0,OP_ADDR}; 
                            MEM_CONTROL <= 1'b0; 
                            MEM_WRITE_DATA <= A_B_select ? B : A;
                            end 
                    endcase
		    if (OPCODE !=LOAD && OPCODE != EQUAL_OP)
                        PROG_ADDR      <= PROG_ADDR + 1;
                end
                LEER_RAM: begin
                    if (A_B_select) B <= MEM_READ_DATA; 
                    else A <= MEM_READ_DATA;
		    PROG_ADDR <= PROG_ADDR + 1;
                end
                ESCRIBIR_RAM: begin
                    // Estado de espera para escritura en RAM, no se necesita lógica adicional aquí
                end
            endcase
        end
    end

    //Definir lógica combinacional
    always @(*) begin
        proximo_estado = estado; // valor por defecto
        case (estado)
            LEER_ROM: proximo_estado = (OPCODE==1||OPCODE==2||OPCODE==3||OPCODE==4||OPCODE==5||OPCODE==9||OPCODE==10)
                                        ? EJECUTAR : LEER_ROM;
            EJECUTAR: begin
                case (OPCODE)
                    EQUAL_OP: proximo_estado = FIN;
                    LOAD: proximo_estado = LEER_RAM; 
                    STORE: proximo_estado = ESCRIBIR_RAM;
                    default: proximo_estado = LEER_ROM;
                endcase
            end
            LEER_RAM:      proximo_estado = LEER_ROM;
            ESCRIBIR_RAM:  proximo_estado = LEER_ROM;
            FIN:           proximo_estado = FIN;
            default:       proximo_estado = LEER_ROM;
        endcase
    end

endmodule
