module DE1_SoC (
	input  wire [2:0] SW,
	output wire [6:0] HEX0_N
);
	reg  [3:0] bcd;
	wire [6:0] seg;

	always @(*) begin
		if (SW == 3'b000)
			bcd = 4'b0000;
		else if (SW == 3'b001)
			bcd = 4'b0010;
		else if (SW == 3'b010)
			bcd = 4'b0100;
		else if (SW == 3'b100)
			bcd = 4'b1000;
		else
			bcd = 4'b1111;
	end

	cd4511 u_cd4511 (bcd[3], bcd[2], bcd[1], bcd[0], seg);

	assign HEX0_N = ~seg;
endmodule
