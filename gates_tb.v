
module gates_tb;

reg A, B;

wire Y_and, Y_or, Y_not;
wire Y_xor, Y_nand, Y_nor;

// Connect the design module
gates uut (
    .A(A),
    .B(B),
    .Y_and(Y_and),
    .Y_or(Y_or),
    .Y_not(Y_not),
    .Y_xor(Y_xor),
    .Y_nand(Y_nand),
    .Y_nor(Y_nor)
);

initial begin

    $dumpfile("gates.vcd");
    $dumpvars(0, gates_tb);

    $monitor("A=%b B=%b | AND=%b OR=%b NOT=%b XOR=%b NAND=%b NOR=%b",
              A, B, Y_and, Y_or, Y_not, Y_xor, Y_nand, Y_nor);

    A = 0; B = 0; #10;
    A = 0; B = 1; #10;
    A = 1; B = 0; #10;
    A = 1; B = 1; #10;

    $finish;

end

endmodule
