module parameter_alu_tb;

    reg [7:0] A, B;
    reg [1:0] S;
    wire [7:0] Y;

    parameter_alu #(8) dut(
        .A(A),
        .B(B),
        .S(S),
        .Y(Y)
    );

    initial begin
        $dumpfile("parameter_alu.vcd");
        $dumpvars(0, parameter_alu_tb);
        A = 8'd5;
        B = 8'd3;

        S = 2'b00; #10;
        $display("ADD: Y = %d", Y);

        S = 2'b01; #10;
        $display("SUB: Y = %d", Y);

        S = 2'b10; #10;
        $display("AND: Y = %d", Y);

        S = 2'b11; #10;
        $display("OR: Y = %d", Y);

        $finish;
    end

endmodule