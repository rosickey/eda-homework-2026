module DE1_SoC(CLOCK_50,SW,HEX0);
	input CLOCK_50;
	input [9:0] SW;
	output [6:0] HEX0;
	wire [6:0] seg;

	cd4511 u_cd4511 (1'b0, SW[0], SW[1], SW[2], 1'b1, 1'b1, 1'b0, seg);

	assign HEX0 = ~seg;
endmodule
