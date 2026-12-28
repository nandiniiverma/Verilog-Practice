
`timescale 1ns/1ps

module mod6_counter_tb;

reg clk, reset;
wire [2:0] count;

mod6_counter uut(
    .clk(clk),
    .reset(reset),
    .count(count)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $dumpfile("mod6_counter.vcd");
    $dumpvars(0, mod6_counter_tb);

    reset = 1;
    #10 reset = 0;

    repeat(12) begin
        @(posedge clk);
        #1 $display("Time=%0t Count=%0d", $time, count);
    end

    $finish;
end

endmodule
