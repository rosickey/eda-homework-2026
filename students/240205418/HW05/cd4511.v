module cd4511 (A, B, C, D, q);
	input wire A;
	input wire B;
	input wire C;
	input wire D;
	output reg [6:0] q;
	always @(*)
	begin
		case ({A, B, C, D})
			4'b0000: q = 7'b1111110;
			4'b0001: q = 7'b0110000;
			4'b0010: q = 7'b1101101;
			4'b0011: q = 7'b1111001;
			4'b0100: q = 7'b0110011;
			4'b0101: q = 7'b1011011;
			4'b0110: q = 7'b1011111;
			4'b0111: q = 7'b1110000;
			4'b1000: q = 7'b1111111;
			4'b1001: q = 7'b1111011;
			default: q= 7'b0000000;
		endcase
	end
endmodule
