module vector_demo;

reg [3:0] A;

initial begin

    A = 4'b1010;

    $display("A = %b", A);
    $display("A[3] = %b", A[3]);
    $display("A[2] = %b", A[2]);
    $display("A[1] = %b", A[1]);
    $display("A[0] = %b", A[0]);
    $display("A[3:2] = %b", A[3:2]);

    $finish;

end

endmodule