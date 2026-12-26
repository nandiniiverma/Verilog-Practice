`timescale 1ns/1ps

module system_tasks_tb;

    reg A;

    initial begin

        $dumpfile("system_tasks.vcd");
        $dumpvars(0, system_tasks_tb);

        $monitor("Time=%0t | A=%b", $time, A);

        A = 0;
        #10 A = 1;
        #10 A = 0;
        #10 A = 1;

        $display("Random number = %0d", $random);

        #10 $finish;

    end

endmodule