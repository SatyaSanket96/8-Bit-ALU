`timescale 1ns/1ps

module tb_alu_8bit;

reg  [7:0] A;
reg  [7:0] B;
reg  [2:0] ALU_Sel;

wire [7:0] Result;
wire Carry;
wire Zero;
wire Overflow;

alu_8bit DUT (
    .A(A),
    .B(B),
    .ALU_Sel(ALU_Sel),
    .Result(Result),
    .Carry(Carry),
    .Zero(Zero),
    .Overflow(Overflow)
);

initial begin

    $display("Time\tA\tB\tSel\tResult\tCarry\tZero\tOverflow");
    $monitor("%0t\t%d\t%d\t%b\t%d\t%b\t%b\t%b",
              $time,A,B,ALU_Sel,Result,Carry,Zero,Overflow);

    // ADD
    A = 8'd20;
    B = 8'd10;
    ALU_Sel = 3'b000;
    #10;

    // SUB
    A = 8'd25;
    B = 8'd5;
    ALU_Sel = 3'b001;
    #10;

    // AND
    A = 8'b10101010;
    B = 8'b11001100;
    ALU_Sel = 3'b010;
    #10;

    // OR
    ALU_Sel = 3'b011;
    #10;

    // XOR
    ALU_Sel = 3'b100;
    #10;

    // NOT
    A = 8'b11110000;
    ALU_Sel = 3'b101;
    #10;

    // MULTIPLICATION
    A = 8'd12;
    B = 8'd4;
    ALU_Sel = 3'b110;
    #10;

    // DIVISION
    A = 8'd20;
    B = 8'd5;
    ALU_Sel = 3'b111;
    #10;

    // DIVISION BY ZERO
    A = 8'd20;
    B = 8'd0;
    ALU_Sel = 3'b111;
    #10;

    // ADD OVERFLOW
    A = 8'd127;
    B = 8'd1;
    ALU_Sel = 3'b000;
    #10;

    $finish;

end

endmodule
