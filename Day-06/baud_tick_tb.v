
`timescale 1ns/1ps

module baud_tick_tb;

reg clk, reset;
wire tick;

baud_tick uut(
    .clk(clk),
    .reset(reset),
    .tick(tick)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $dumpfile("baud_tick.vcd");
    $dumpvars(0, baud_tick_tb);

    reset = 1;
    #10 reset = 0;

    repeat(16) begin
        @(posedge clk);
        #1 $display("Time=%0t Tick=%b", $time, tick);
    end

    $finish;
end

endmodule
