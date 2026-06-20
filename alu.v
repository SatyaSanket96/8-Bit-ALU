module alu_8bit (
    input  [7:0] A,
    input  [7:0] B,
    input  [2:0] ALU_Sel,

    output reg [7:0] Result,
    output reg Carry,
    output reg Zero,
    output reg Overflow
);

reg [8:0] temp;

always @(*) begin

    // Default values
    Result   = 8'b0;
    Carry    = 1'b0;
    Overflow = 1'b0;

    case(ALU_Sel)

        // 000 : Addition
        3'b000: begin
            temp = A + B;
            Result = temp[7:0];
            Carry  = temp[8];

            // Signed overflow detection
            Overflow = (~(A[7]^B[7])) & (A[7]^Result[7]);
        end

        // 001 : Subtraction
        3'b001: begin
            temp = A - B;
            Result = temp[7:0];
            Carry  = temp[8];

            Overflow = (A[7]^B[7]) & (A[7]^Result[7]);
        end

        // 010 : AND
        3'b010:
            Result = A & B;

        // 011 : OR
        3'b011:
            Result = A | B;

        // 100 : XOR
        3'b100:
            Result = A ^ B;

        // 101 : NOT A
        3'b101:
            Result = ~A;

        // 110 : Multiplication
        3'b110:
            Result = A * B;

        // 111 : Division
        3'b111: begin
            if(B != 0)
                Result = A / B;
            else
                Result = 8'hFF; // Error indication
        end

    endcase

    // Zero Flag
    Zero = (Result == 8'b0);

end

endmodule
