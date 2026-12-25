module parameter_adder_tb;

    reg [7:0] A, B;
    wire [8:0] Sum;

    parameter_adder #(8) dut(
        .A(A),
        .B(B),
        .Sum(Sum)
    );

    initial begin
        A = 8'd10; B = 8'd20;
        #10;
        $display("A=%d B=%d Sum=%d", A, B, Sum);

        A = 8'd100; B = 8'd50;
        #10;
        $display("A=%d B=%d Sum=%d", A, B, Sum);

        A = 8'd255; B = 8'd1;
        #10;
        $display("A=%d B=%d Sum=%d", A, B, Sum);

        $finish;
    end

endmodule