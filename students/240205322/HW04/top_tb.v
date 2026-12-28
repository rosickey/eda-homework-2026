`timescale 1ns/1ns
module cd40110_tb;
	wire clk;
	reg reset;
	reg latch;
	wire carry_a;
	wire carry_b;
	wire borrow_a;
	wire borrow_b;
	wire [6:0] seg_a;
	wire [6:0] seg_b;

	clk_gen u_clk_gen(clk);
	cd40110 u_units(clk,1'b0,reset,latch,carry_a,borrow_a,seg_a);
	cd40110 u_tens(carry_a,1'b0,reset,latch,carry_b,borrow_b,seg_b);

	initial
	begin
		$dumpfile("cd40110.vcd");
		$dumpvars();
		reset=1;
		latch=0;
		#20 reset=0;
		#2000 $finish;
	end

	always@(posedge clk)
	begin
		if(!reset)
			$display("time=%0t count=%0d%0d seg_a=%b seg_b=%b",$time,u_tens.count,u_units.count,seg_a,seg_b);
	end
endmodule
