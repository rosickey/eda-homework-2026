// CD4028  BCD-十进制译码器（输出高有效）
// 输入 din = A3 A2 A1 A0 ，0~9 对应 Y0~Y9 输出高电平，其余输出低电平
// 10~15 为无效 BCD 码，所有输出均为低电平
module cd4028(
    input  [3:0] din,
    output reg [9:0] y
);

always @(*) begin
    y = 10'b0000000000;
    if (din <= 4'd9) begin
        y[din] = 1'b1;
    end
end

endmodule