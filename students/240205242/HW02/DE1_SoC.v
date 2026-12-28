module DE1_SoC (
    CLOCK_50,
    SW,
    KEY_N,
    LEDR,
    HEX0_N,
    HEX1_N,
    HEX2_N,
    HEX3_N,
    HEX4_N,
    HEX5_N
);

input CLOCK_50;
input [9:0] SW;
input [3:0] KEY_N;
output [9:0] LEDR;
output [6:0] HEX0_N;
output [6:0] HEX1_N;
output [6:0] HEX2_N;
output [6:0] HEX3_N;
output [6:0] HEX4_N;
output [6:0] HEX5_N;

wire clk_1hz;
wire rst;

// KEY0 按键低有效，转高电平给 CD4017 做复位
assign rst = ~KEY_N[0];

// 位置关联例化，无 .端口名 写法，完全符合课本规范
clk_gen u_clk_gen(CLOCK_50, clk_1hz);
cd4017 u_cd4017(clk_1hz, rst, LEDR);

// 数码管全部熄灭（本次作业不用）
assign HEX0_N = 7'b1111111;
assign HEX1_N = 7'b1111111;
assign HEX2_N = 7'b1111111;
assign HEX3_N = 7'b1111111;
assign HEX4_N = 7'b1111111;
assign HEX5_N = 7'b1111111;

endmodule