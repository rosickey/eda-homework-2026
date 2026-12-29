module DE1_SoC (
    input  wire CLOCK_500Hz,
    input  wire [9:0]  SW,
    input  wire [3:0] KEY_N,
    output wire [9:0]  LEDR,
    output wire [6:0]  HEX0_N,
    output wire [6:0]  HEX1_N,
    output wire [6:0]  HEX2_N,
    output wire [6:0]  HEX3_N,
    output wire [6:0]  HEX4_N,
    output wire [6:0]  HEX5_N
);

wire [9:0] led_q;
wire       carry_out;

// KEY_N 为低电平有效，cd4017 的 reset 为高电平有效，取反后作为复位信号
wire reset = ~KEY_N[0];

// 500Hz 分频：DIV=25 时慢时钟约 10Hz（每 100ms 走一个 LED），流水速度肉眼可见
localparam DIV = 25;
reg [5:0] div_cnt = 0;
reg       slow_clk = 0;

always @(posedge CLOCK_500Hz) begin
    if (div_cnt == DIV - 1) begin
        div_cnt <= 0;
        slow_clk <= ~slow_clk;
    end else begin
        div_cnt <= div_cnt + 1'b1;
    end
end

// 例化 CD4017：q 为独热码，慢时钟驱动，0→9 循环流水
cd4017 u_cd4017 (slow_clk, reset, 1'b0, carry_out, led_q);

assign LEDR = led_q;

// 七段数码管熄灭（低电平有效，全 1 表示熄灭）
assign HEX0_N = 7'b1111111;
assign HEX1_N = 7'b1111111;
assign HEX2_N = 7'b1111111;
assign HEX3_N = 7'b1111111;
assign HEX4_N = 7'b1111111;
assign HEX5_N = 7'b1111111;

endmodule