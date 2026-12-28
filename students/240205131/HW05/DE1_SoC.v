module DE1_SoC(LEDR);
output [9:0] LEDR;
reg por = 1;
reg [16:0] div = 0;
wire clk;
wire [9:0] q;
wire reset = por | q[8];

clk_gen u_clk(clk);
cd4017 u_cd4017(div[16], reset, 1'b0, , q);

always @(posedge clk)
	{por, div} <= {1'b0, div + 1'b1};

assign LEDR = {2'b00, q[7:0]};
endmodule
