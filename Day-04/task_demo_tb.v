`timescale 1ns/1ps

module task_demo_tb;

    reg A, B;
    reg Y;

    task check_and;
        input a, b;
        begin
            A = a;
            B = b;
            #10;
            Y = A & B;
            $display("A=%b B=%b Y=%b", A, B, Y);
        end
    endtask

    initial begin
        $dumpfile("task_demo.vcd");
        $dumpvars(0, task_demo_tb);

        check_and(0,0);
        check_and(0,1);
        check_and(1,0);
        check_and(1,1);

        $finish;
    end

endmodule