module parameter_alu #(parameter N = 4)(
    input [N-1:0] A, B,
    input [1:0] S,
    output reg [N-1:0] Y
);

    always @(*) begin
        case(S)
            2'b00: Y = A + B;
            2'b01: Y = A - B;
            2'b10: Y = A & B;
            2'b11: Y = A | B;
            default: Y = 0;
        endcase
    end

endmodule