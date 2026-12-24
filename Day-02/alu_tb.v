module alu_tb;

reg [3:0] A, B;
reg [1:0] S;
wire [3:0] Y;

alu uut (
    .A(A),
    .B(B),
    .S(S),
    .Y(Y)
);

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    $monitor("A=%d B=%d S=%b | Y=%d",
              A, B, S, Y);

    A=5; B=3;

    S=2'b00; #10;
    S=2'b01; #10;
    S=2'b10; #10;
    S=2'b11; #10;

    $finish;

end

endmodule