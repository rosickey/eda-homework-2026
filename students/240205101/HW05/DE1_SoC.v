module DE1_SoC (
	input  wire [3:0] KEY_N,
	output wire [7:0] LEDR
				);
	wire	clk;
	wire 	reset;
	wire	inhibit;
	wire	[7:0]	q;
	wire	carry_out;

	assign reset	= ~KEY_N[0];
    	assign inhibit	= ~KEY_N[1];
	clk_gen u_clk_gen(clk);
    	cd4017 u_cd4017 (clk, reset, inhibit, carry_out, q);

   	assign LEDR = {2'b00,q[7:0]};
	
endmodule
