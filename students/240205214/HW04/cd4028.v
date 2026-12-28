`timescale 1ns/1ps
module cd4028(data,y);
	input [3:0] data;
	output [9:0] y;
	reg [9:0] y;

	always @(data)
	begin
		if(data < 4'd10)
			y = 10'b0000_0000_01 << data;
		else
			y = 10'b00_0000_0000;
	end
endmodule
