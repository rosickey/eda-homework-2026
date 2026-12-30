module top_tb;
	wire clk;
	reg clr;
	reg up_down;
	wire [3:0] q;
	wire [6:0] seg;

	clk_gen u_clk_gen (clk);
	cd40110 u_cd40110 (clk, clr, up_down, q);
	led u_led (q, seg);

	initial
	begin
		$dumpfile("wave.vcd");
		$dumpvars(0, top_tb);
		clr = 1'b1;
		up_down = 1'b1;
		#25 clr = 1'b0;
		#300 up_down = 1'b0;
		#300 $finish;
	end
endmodule
