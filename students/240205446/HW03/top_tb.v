module top_tb;
	wire clk;
	reg reset;
	wire carry_units;
	wire carry_tens;
	wire [9:0] q_units;
	wire [9:0] q_tens;
	wire clk_tens;

	clk_gen u_clk_gen(clk);
	cd4017 u_units(clk,reset,1'b0,carry_units,q_units);
	cd4017 u_tens(clk_tens,reset,1'b0,carry_tens,q_tens);

	assign clk_tens=~carry_units;

	initial
	begin
		reset=1;
		$dumpfile("top_tb.vcd");
		$dumpvars(0,top_tb);
		#25 reset=0;
		#1995 $finish;
	end
endmodule
