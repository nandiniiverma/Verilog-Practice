`timescale 1ns/1ps

module alu_self_check_tb;

    reg [3:0] A, B;
    reg [1:0] S;
    wire [3:0] Y;

    reg [3:0] expected;

    alu dut(.A(A), .B(B), .S(S), .Y(Y));

    task check_result;
        input [3:0] a, b;
        input [1:0] sel;
        input [3:0] exp;
        begin
            A = a;
            B = b;
            S = sel;
            expected = exp;
            #10;

            if (Y === expected)
                $display("PASS: A=%d B=%d S=%b Y=%d",
                         A, B, S, Y);
            else
                $display("FAIL: A=%d B=%d S=%b Expected=%d Actual=%d",
                         A, B, S, expected, Y);
        end
    endtask

    initial begin
        $dumpfile("alu_self_check.vcd");
        $dumpvars(0, alu_self_check_tb);

        check_result(5, 3, 2'b00, 8);
        check_result(5, 3, 2'b01, 2);
        check_result(5, 3, 2'b10, 1);
        check_result(5, 3, 2'b11, 7);

        $finish;
    end

endmodule