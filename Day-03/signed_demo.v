module signed_demo;

    reg signed [3:0] A, B;
    reg signed [4:0] Sum;

    initial begin
        A = -4'sd5;
        B =  4'sd3;

        Sum = A + B;

        $display("A = %d", A);
        $display("B = %d", B);
        $display("Sum = %d", Sum);

        $finish;
    end

endmodule