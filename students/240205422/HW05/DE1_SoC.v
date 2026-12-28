module DE1_SoC(SW, HEX0_N);
	input [9:0] SW;
	output [6:0] HEX0_N;
	wire a, b, c, d, e, f, g;

	cd4511 u_4511(1'b0, SW[0], SW[1], SW[2], a, b, c, d, e, f, g);

	assign HEX0_N = ~{g, f, e, d, c, b, a};
endmodule
