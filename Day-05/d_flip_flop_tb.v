`timescale 1ns/1ps

module d_flip_flop_tb;

    reg clk, reset, D;
    wire Q;

    d_flip_flop dut(
        .clk(clk),
        .reset(reset),
        .D(D),
        .Q(Q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        D = 0;

        $dumpfile("d_flip_flop.vcd");
        $dumpvars(0, d_flip_flop_tb);

        #10 reset = 0;
        D = 1;

        #20 D = 0;

        #20 $finish;
    end

    initial begin
        $monitor("Time=%0t clk=%b reset=%b D=%b Q=%b",
                 $time, clk, reset, D, Q);
    end

endmodule