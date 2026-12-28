`timescale 1ns/1ps
module top_tb;
	wire clk;
	reg [3:0] data;
	wire [9:0] y;

	clk_gen u_clk(clk);
	cd4028 u_dec(data,y);

	always @(posedge clk)
	begin
		if(data == 4'd9)
			data <= 4'd0;
		else
			data <= data + 1;
	end

	initial
	begin
		$dumpfile("cd4028.vcd");
		$dumpvars(0, top_tb);
		data = 4'd0;
		#400;
		$finish;
	end
endmodule
