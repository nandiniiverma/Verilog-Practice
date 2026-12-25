module parameter_adder #(parameter N = 4)(
    input [N-1:0] A, B,
    output [N:0] Sum
);

    assign Sum = A + B;

endmodule