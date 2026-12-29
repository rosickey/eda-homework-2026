module DE1_SoC (
    input wire CLOCK_50,
    input wire [9:0] SW,
    input wire [3:0] KEY_N,
    output wire [9:0] LEDR,
    output wire [6:0] HEX0_N,
    output wire [6:0] HEX1_N,
    output wire [6:0] HEX2_N,
    output wire [6:0] HEX3_N,
    output wire [6:0] HEX4_N,
    output wire [6:0] HEX5_N
);

wire clk;
wire reset;
wire [9:0] q;


clk_gen u_clk_gen(clk);
cd4017 u_cd4017(clk, reset, q);

assign reset = ~KEY_N[0];
assign LEDR  = {2'b00, q[7:0]};

assign HEX0_N = 7'b1111111;
assign HEX1_N = 7'b1111111;
assign HEX2_N = 7'b1111111;
assign HEX3_N = 7'b1111111;
assign HEX4_N = 7'b1111111;
assign HEX5_N = 7'b1111111;

endmodule
