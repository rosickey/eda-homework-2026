`timescale 1ns/1ps
// 4位BCD计数器：0~9循环，为CD4028提供BCD码输入
module bcd_cnt(clk, reset, bcd);
    input clk;
    input reset;
    output [3:0] bcd;
    reg [3:0] cnt;
    assign bcd = cnt;
    always @(posedge clk or posedge reset) begin
        if (reset)
            cnt <= 4'd0;
        else if (cnt == 4'd9)
            cnt <= 4'd0;
        else
            cnt <= cnt + 1'b1;
    end
endmodule
