`timescale 1ns/1ps

module clock_gen;

    reg clk;

    initial begin
        clk = 0;
        $dumpfile("clock_gen.vcd");
        $dumpvars(0, clock_gen);
        #50;
        $finish;
    end

    always #5 clk = ~clk;

endmodule