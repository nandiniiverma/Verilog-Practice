`timescale 1ns/1ps

module register_4bit_tb;

    reg clk, reset;
    reg [3:0] D;
    wire [3:0] Q;

    register_4bit dut(
        .clk(clk),
        .reset(reset),
        .D(D),
        .Q(Q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        D = 4'b0000;

        $dumpfile("register_4bit.vcd");
        $dumpvars(0, register_4bit_tb);

        #10 reset = 0;
        D = 4'b1010;

        #10 D = 4'b1100;
        #10 D = 4'b0111;

        #10 $finish;
    end

    initial begin
        $monitor("Time=%0t clk=%b reset=%b D=%b Q=%b",
                 $time, clk, reset, D, Q);
    end

endmodule