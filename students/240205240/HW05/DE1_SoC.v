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

wire clk_slow;
wire carry_out;
wire [9:0] q;

reg [24:0] cnt_div = 25'd0;
always @(posedge CLOCK_50) begin
    cnt_div <= cnt_div + 1'b1;
end
assign clk_slow = cnt_div[20];

cd4017 u_cd4017(
    clk_slow,
    !KEY_N[0],
    SW[0],
    carry_out,
    q
);

assign LEDR = q;
assign HEX0_N = 7'b1111111;
assign HEX1_N = 7'b1111111;
assign HEX2_N = 7'b1111111;
assign HEX3_N = 7'b1111111;
assign HEX4_N = 7'b1111111;
assign HEX5_N = 7'b1111111;

endmodule
