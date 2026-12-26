`timescale 1ns/1ps

module reset_demo;

    reg clk, reset, D;
    reg Q_sync, Q_async;

    always #5 clk = ~clk;

    // Synchronous reset
    always @(posedge clk) begin
        if (reset)
            Q_sync <= 0;
        else
            Q_sync <= D;
    end

    // Asynchronous reset
    always @(posedge clk or posedge reset) begin
        if (reset)
            Q_async <= 0;
        else
            Q_async <= D;
    end

    initial begin
        clk = 0;
        reset = 0;
        D = 1;

        $dumpfile("reset_demo.vcd");
        $dumpvars(0, reset_demo);

        #12 reset = 1;
        #8 reset = 0;
        #20 $finish;
    end

    initial begin
        $monitor("Time=%0t clk=%b reset=%b sync=%b async=%b",
                 $time, clk, reset, Q_sync, Q_async);
    end

endmodule