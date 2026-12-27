`timescale 1ns/1ps

module assignment_demo;

    reg A_block, B_block;
    reg A_nonblock, B_nonblock;

    initial begin
        A_block = 0;
        B_block = 1;

        A_nonblock = 0;
        B_nonblock = 1;

        #10;

        // Blocking assignment
        A_block = B_block;
        B_block = A_block;

        // Non-blocking assignment
        A_nonblock <= B_nonblock;
        B_nonblock <= A_nonblock;

        #1;

        $display("Blocking: A=%b B=%b",
                 A_block, B_block);

        $display("Non-blocking: A=%b B=%b",
                 A_nonblock, B_nonblock);

        $finish;
    end

endmodule