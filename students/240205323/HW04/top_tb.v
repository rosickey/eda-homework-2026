module top_tb;
	wire clk;
	wire [6:0] seg;
	wire carry;
	reg reset;
	initial
	begin
		reset = 1'b1;
		#40 reset = 1'b0;
	end
	clk_gen u_clk(clk);
	cd40110 u_cd40110(clk,reset,seg,carry);
	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars();
		#400 $finish;
	end
endmodule
