
module gates(
    input A,
    input B,
    output Y_and,
    output Y_or,
    output Y_not,
    output Y_xor,
    output Y_nand,
    output Y_nor
);

assign Y_and  = A & B;
assign Y_or   = A | B;
assign Y_not  = ~A;
assign Y_xor  = A ^ B;
assign Y_nand = ~(A & B);
assign Y_nor  = ~(A | B);

endmodule
