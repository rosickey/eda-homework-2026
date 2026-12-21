module cd40110(clk_up,clk_down,reset,latch,carry_out,borrow_out,seg);
	input clk_up,clk_down;
	input reset,latch;
	output carry_out,borrow_out;
	output [6:0] seg;
	reg [3:0] count;
	reg [6:0] seg_code;
	reg [6:0] seg_hold;
	always@(posedge clk_up or posedge reset)
	begin
		if(reset)
			count<=4'd0;
		else if(count==4'd9)
			count<=4'd0;
		else
			count<=count+1'b1;
	end
	always@(posedge clk_down or posedge reset)
	begin
		if(reset)
			count<=4'd0;
		else if(count==4'd0)
			count<=4'd9;
		else
			count<=count-1'b1;
	end
	assign carry_out = ~(count==4'd9);
	assign borrow_out = ~(count==4'd0);
	always@(*)
	begin
		case(count)
			4'd0: seg_code=7'b1111110;
			4'd1: seg_code=7'b0110000;
			4'd2: seg_code=7'b1101101;
			4'd3: seg_code=7'b1111001;
			4'd4: seg_code=7'b0110011;
			4'd5: seg_code=7'b1011011;
			4'd6: seg_code=7'b1011111;
			4'd7: seg_code=7'b1110000;
			4'd8: seg_code=7'b1111111;
			default: seg_code=7'b1111011;
		endcase
	end
	always@(posedge latch)
		seg_hold<=seg_code;
	assign seg = latch ? seg_hold : seg_code;
endmodule
