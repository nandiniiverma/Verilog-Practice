
`timescale 1ns/1ps

module clock_enable_counter_tb;

reg clk, reset, enable;
wire [3:0] count;

clock_enable_counter uut(
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .count(count)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $dumpfile("clock_enable_counter.vcd");
    $dumpvars(0, clock_enable_counter_tb);

    reset = 1;
    enable = 0;
    #10 reset = 0;

    enable = 1;
    repeat(4) begin
        @(posedge clk);
        #1 $display("Enable=1 Count=%d", count);
    end

    enable = 0;
    repeat(3) begin
        @(posedge clk);
        #1 $display("Enable=0 Count=%d", count);
    end

    enable = 1;
    repeat(3) begin
        @(posedge clk);
        #1 $display("Enable=1 Count=%d", count);
    end

    $finish;
end

endmodule
