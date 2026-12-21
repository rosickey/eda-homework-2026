module cd40110(clk,reset,seg,carry);
	input clk;
	input reset;
	output reg [6:0] seg;
	output carry;
	reg [3:0] count;
	always@(posedge clk or posedge reset)
	begin
		if(reset)
			count<=4'd0;
		else if(count==4'd9)
			count<=4'd0;
		else
			count<=count+1'b1;
	end
	assign carry = (count==4'd9);
	always@(*)
	begin
		case(count)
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
endmodule
