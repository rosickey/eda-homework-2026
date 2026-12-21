`timescale 1ns/1ps

module top_tb;
	reg en;
	reg [3:0] bcd;
	wire clk;
	wire [9:0] q;

	clk_gen u1(clk);
	cd4028 u2(bcd[0],bcd[1],bcd[2],bcd[3],en,
	          q[0],q[1],q[2],q[3],q[4],
	          q[5],q[6],q[7],q[8],q[9]);

	always@(negedge clk)
	begin
		if(bcd < 4'b1111)
			bcd <= bcd + 4'b0001;
	end

	initial
	begin
		$dumpfile("done");
		$dumpvars();
		bcd = 4'b0000;
		en = 1'b1;
		#90 en = 1'b0;
		#20 en = 1'b1;
		#210 $finish;
	end
endmodule
