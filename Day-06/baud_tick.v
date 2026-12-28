
module baud_tick(
    input clk,
    input reset,
    output reg tick
);

reg [2:0] count;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        count <= 0;
        tick <= 0;
    end
    else if (count == 3) begin
        count <= 0;
        tick <= 1;
    end
    else begin
        count <= count + 1;
        tick <= 0;
    end
end

endmodule
