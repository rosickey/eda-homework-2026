module cd4028(bcd,q,bcd_out);
	input [3:0] bcd;
	output [9:0] q ;
	output [3:0] bcd_out ;

	reg [3:0] bcd_out;

	assign q = (bcd <= 4'd9) ? (10'b0000_0000_01 << bcd) : 10'b0000_0000_00;

	always @(*)
		begin
	case (1'b1)
		q[0]: bcd_out = 4'b0000;
		q[1]: bcd_out = 4'b0001;
		q[2]: bcd_out = 4'b0010;
		q[3]: bcd_out = 4'b0011;
		q[4]: bcd_out = 4'b0100;
		q[5]: bcd_out = 4'b0101;
		q[6]: bcd_out = 4'b0110;
		q[7]: bcd_out = 4'b0111;
		q[8]: bcd_out = 4'b1000;
		q[9]: bcd_out = 4'b1001;
		default: bcd_out = 4'b1111;
	endcase
		end
endmodule