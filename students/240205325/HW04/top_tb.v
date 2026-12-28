`timescale 1ns/1ps

module top_tb;
		wire clk;
		reg  up_en;
		wire clk_up;
		reg  clk_down;
		reg  reset, latch, inhibit;
		wire carry_out, borrow_out;
		wire [3:0] q;
		wire [6:0] seg;

		assign clk_up = clk & up_en;

		clk_gen u_clk_gen(.clk(clk));

		cd40110 u_cd40110(clk_up, clk_down, reset, latch, inhibit, carry_out, borrow_out, q, seg);

		initial
		begin
				$dumpfile("top_tb.vcd");
				$dumpvars(0, top_tb);
				reset = 1;
				latch = 0;
				inhibit = 0;
				up_en = 1;
				clk_down = 0;
				#25  reset = 0;
				#180 inhibit = 1;
				#50  inhibit = 0;
				     up_en = 0;
				#20  clk_down = 1;
				#40  clk_down = 0;
				#40  clk_down = 1;
				#40  clk_down = 0;
				#40  clk_down = 1;
				#40  clk_down = 0;
				#10  up_en = 1;
				     latch = 1;
				#60  latch = 0;
				     up_en = 0;
				#60  reset = 1;
				#40  reset = 0;
				     up_en = 1;
				#80  $finish;
		end
endmodule
