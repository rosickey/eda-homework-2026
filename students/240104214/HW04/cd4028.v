module cd4028(bcd,reset,inhibit,q);
	input [3:0] bcd;
	input reset,inhibit;
	output[9:0] q;
	reg[9:0] q;

	always@(*)
	begin
		if(reset)
			q=10'b0000_0000_00;
		else if(inhibit)
			q=10'b0000_0000_00;
		else
		begin
			case(bcd)
				4'd0: q=10'b0000_0000_01;
				4'd1: q=10'b0000_0000_10;
				4'd2: q=10'b0000_0001_00;
				4'd3: q=10'b0000_0010_00;
				4'd4: q=10'b0000_0100_00;
				4'd5: q=10'b0000_1000_00;
				4'd6: q=10'b0001_0000_00;
				4'd7: q=10'b0010_0000_00;
				4'd8: q=10'b0100_0000_00;
				4'd9: q=10'b1000_0000_00;
				default: q=10'b0000_0000_00;
			endcase
		end
	end
endmodule
