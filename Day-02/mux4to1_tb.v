module mux4to1_tb;

reg A, B, C, D;
reg S1, S0;
wire Y;

mux4to1 uut (
    .A(A), .B(B), .C(C), .D(D),
    .S1(S1), .S0(S0),
    .Y(Y)
);

initial begin

    $dumpfile("mux4to1.vcd");
    $dumpvars(0, mux4to1_tb);

    $monitor("S1=%b S0=%b | Y=%b",
              S1, S0, Y);

    A=0; B=1; C=0; D=1;

    S1=0; S0=0; #10;
    S1=0; S0=1; #10;
    S1=1; S0=0; #10;
    S1=1; S0=1; #10;

    $finish;

end

endmodule