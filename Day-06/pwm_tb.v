
`timescale 1ns/1ps

module pwm_tb;

reg clk, reset;
reg [3:0] duty;
wire pwm_out;

pwm uut(
    .clk(clk),
    .reset(reset),
    .duty(duty),
    .pwm_out(pwm_out)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $dumpfile("pwm.vcd");
    $dumpvars(0, pwm_tb);

    reset = 1;
    duty = 4'd4;
    #10 reset = 0;

    repeat(32) begin
        @(posedge clk);
        #1 $display("Count=%d Duty=%d PWM=%b",
                    uut.count, duty, pwm_out);
    end

    $finish;
end

endmodule
