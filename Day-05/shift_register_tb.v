`timescale 1ns/1ps

module shift_register_tb;

    reg clk, reset, serial_in;
    wire [3:0] Q;

    shift_register dut(
        .clk(clk),
        .reset(reset),
        .serial_in(serial_in),
        .Q(Q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        serial_in = 0;

        $dumpfile("shift_register.vcd");
        $dumpvars(0, shift_register_tb);

        #10 reset = 0;

        serial_in = 1;
        #10 serial_in = 0;
        #10 serial_in = 1;
        #10 serial_in = 1;
        #10 serial_in = 0;

        #10 $finish;
    end

    initial begin
        $monitor("Time=%0t clk=%b reset=%b serial_in=%b Q=%b",
                 $time, clk, reset, serial_in, Q);
    end

endmodule