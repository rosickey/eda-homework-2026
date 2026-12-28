module top_tb;
	wire clk;
	wire clk_up,clk_down;
	reg reset,latch,disp_en,up;
	wire carry,borrow;
	wire[3:0] q;
	wire[6:0] seg;

	clk_gen u_clk(clk);
	assign clk_up = clk & up;
	assign clk_down = clk & ~up;
	cd40110 u_cd40110(clk_up,clk_down,reset,latch,disp_en,carry,borrow,q,seg);

	initial
	begin
		$dumpfile("wave.vcd");
		$dumpvars(0, top_tb);
		$monitor("at %t,q=%d,seg=%b,carry=%b,borrow=%b,latch=%b,disp_en=%b,up=%b",$time,q,seg,carry,borrow,latch,disp_en,up);
		reset = 1;
		latch = 0;
		disp_en = 1;
		up = 1;
		#25 reset = 0;
		#200;
		@(negedge clk) up = 0;
		#200;
		@(negedge clk) up = 1;
		#100;
		@(negedge clk) latch = 1;
		#100;
		@(negedge clk) latch = 0;
		#100;
		@(negedge clk) disp_en = 0;
		#100;
		@(negedge clk) disp_en = 1;
		#100;
		reset = 1;
		#20 $finish;
	end
endmodule
