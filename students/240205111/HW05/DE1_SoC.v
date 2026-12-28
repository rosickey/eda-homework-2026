// The real DE1-SoC top-level interface: these are the board's own pin
// names, not a stand-in for them, so this file can go straight into
// Quartus with only a pin assignment added. Every port here is optional
// for the simulator - a design that only declares SW and LEDR is a
// perfectly normal first lab.
module DE1_SoC(LEDR);
	output [9:0] LEDR;

	wire clk_sig;
	wire [9:0] q_out;
	wire rst;
	reg reset;

	clk_gen u_clk_gen(clk_sig);
	cd4017 u_cd4017(clk_sig, rst, 1'b0, , q_out);

	initial
	begin
		reset = 1'b1;
		#25 reset = 1'b0;
	end

	assign rst = reset | q_out[8];
	assign LEDR = {2'b00, q_out[7:0]};
endmodule

