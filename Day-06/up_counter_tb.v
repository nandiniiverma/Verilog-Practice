
`timescale 1ns/1ps

module up_counter_tb;

reg clk, reset;
wire [2:0] count;

up_counter uut(
    .clk(clk),
    .reset(reset),
    .count(count)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $dumpfile("up_counter.vcd");
    $dumpvars(0, up_counter_tb);

    reset = 1;
    #10 reset = 0;

    repeat(10) begin
        @(posedge clk);
        #1 $display("Time=%0t Count=%b (%0d)",
                    $time, count, count);
    end

    $finish;
end

endmodule
