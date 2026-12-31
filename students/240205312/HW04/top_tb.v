module top_tb;
	wire clk;
	reg reset;
	wire carry_units,carry_tens;
	wire [6:0] seg_units,seg_tens;

	clk_gen u_clk(clk);
	cd40110 u_units(clk,reset,1'b1,1'b0,1'b0,4'd0,seg_units,carry_units);
	cd40110 u_tens(clk,reset,1'b1,~carry_units,1'b0,4'd0,seg_tens,carry_tens);

	initial
	begin
		reset = 1'b1;
		#40 reset = 1'b0;
	end

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0,top_tb);
		#2200 $finish;
	end
endmodule
