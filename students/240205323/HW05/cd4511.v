module cd4511(a,b,c,d,bi,lt,le,seg);
	input a,b,c,d,bi,lt,le;
	output reg [6:0] seg;
	reg [3:0] bcd;
	always@(*)
	begin
		bcd = {d,c,b,a};
		if(bi==1'b0)
			seg = 7'b0000000;
		else if(lt==1'b0)
			seg = 7'b1111111;
		else if(le==1'b0)
		begin
			case(bcd)
				4'd0: seg = 7'b0111111;
				4'd1: seg = 7'b0000110;
				4'd2: seg = 7'b1011011;
				4'd3: seg = 7'b1001111;
				4'd4: seg = 7'b1100110;
				4'd5: seg = 7'b1101101;
				4'd6: seg = 7'b1111101;
				4'd7: seg = 7'b0000111;
				4'd8: seg = 7'b1111111;
				4'd9: seg = 7'b1101111;
				default: seg = 7'b0000000;
			endcase
		end
	end
endmodule
