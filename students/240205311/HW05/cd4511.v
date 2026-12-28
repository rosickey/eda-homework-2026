module cd4511(a0, a1, a2, a3, a, b, c, d, e, f, g);
	input a0, a1, a2, a3;
	output a, b, c, d, e, f, g;
	reg a, b, c, d, e, f, g;
	reg [3:0] bin;

	always @(a0 or a1 or a2 or a3)
	begin
		bin = {a3, a2, a1, a0};
		case (bin)
			4'h0: {a, b, c, d, e, f, g} = 7'b0111111;
			4'h1: {a, b, c, d, e, f, g} = 7'b0000110;
			4'h2: {a, b, c, d, e, f, g} = 7'b1011011;
			4'h3: {a, b, c, d, e, f, g} = 7'b1001111;
			4'h4: {a, b, c, d, e, f, g} = 7'b1100110;
			4'h5: {a, b, c, d, e, f, g} = 7'b1101101;
			4'h6: {a, b, c, d, e, f, g} = 7'b1111101;
			4'h7: {a, b, c, d, e, f, g} = 7'b0000111;
			4'h8: {a, b, c, d, e, f, g} = 7'b1111111;
			4'h9: {a, b, c, d, e, f, g} = 7'b1101111;
			default: {a, b, c, d, e, f, g} = 7'b0000000;
		endcase
	end
endmodule