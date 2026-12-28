`timescale 1ms / 1ms
module top_tb;
	wire clk_1s;
	reg reset;
	reg dir;
	wire up_ones, down_ones;
	wire up_tens, down_tens;
	wire carry_ones, borrow_ones;
	wire carry_tens, borrow_tens;
	wire [3:0] bcd_ones, bcd_tens;

	clk_gen_1s u_clk(clk_1s);
	cd40110 u_ones(up_ones, down_ones, reset, carry_ones, borrow_ones, bcd_ones);
	cd40110 u_tens(up_tens, down_tens, reset, carry_tens, borrow_tens, bcd_tens);

	assign up_ones = clk_1s & dir;
	assign down_ones = clk_1s & ~dir;
	assign up_tens = ~carry_ones;
	assign down_tens = ~borrow_ones;

	initial
		begin
			reset = 1;
			dir = 1;
			#1200 reset = 0;
			#12000 dir = 0;
			#15000 dir = 1;
		end

	initial
		begin
			$dumpfile("done.vcd");
			$dumpvars();
		end

	initial
		begin
			#32000 $finish();
		end

	always @(posedge clk_1s)
		$strobe("time=%0t  %0d%0d", $time, bcd_tens, bcd_ones);
endmodule
