// DE1-SoC 顶层：按下 KEY3 后 LEDR 依次点亮形成流水灯
module DE1_SoC (
    input  wire        CLOCK_50,
    input  wire [9:0]  SW,
    input  wire [3:0]  KEY_N,
    output wire [9:0]  LEDR,
    output wire [6:0]  HEX0_N,
    output wire [6:0]  HEX1_N,
    output wire [6:0]  HEX2_N,
    output wire [6:0]  HEX3_N,
    output wire [6:0]  HEX4_N,
    output wire [6:0]  HEX5_N
);
    wire clk;
    wire [9:0] q;

    clk_gen u_clk (clk);
    cd4017 u_cd4017 (clk, q);

    // KEY3 按下(低有效)后流水灯依次点亮，松开则全灭
    assign LEDR = (~KEY_N[3]) ? q : 10'b0;

    assign HEX0_N = 7'b1111111;
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;
endmodule
