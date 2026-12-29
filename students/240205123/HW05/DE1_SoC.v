module DE1_SoC (
    input  wire       CLOCK_50,
    input  wire [9:0] SW,
    input  wire [3:0] KEY_N,
    output wire [9:0] LEDR,
    output wire [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N
);
    wire       slow_clk;
    wire       co_unused;
    wire [7:0] led8;

    clk_gen #(500_000) u_clk (CLOCK_50, slow_clk);
    cd4017 u_cnt (slow_clk, ~KEY_N[0], SW[0], co_unused, led8);

    assign LEDR = {2'b00, led8};
    assign {HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N} = {6{7'b1111111}};
endmodule