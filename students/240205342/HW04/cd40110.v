module cd40110(clk_up,clk_down,reset,latch,disp_en,carry,borrow,q,seg);
		input clk_up,clk_down,reset,latch,disp_en;
		output carry,borrow;
		output[3:0] q;
		output[6:0] seg;
		reg[3:0] count;
		reg[3:0] shown;

		assign carry=~(count==4'd9);
		assign borrow=~(count==4'd0);
		assign q=count;
		assign seg=(reset|~disp_en)?7'b0000000:seg_code(shown);

		always@(posedge clk_up or posedge clk_down or posedge reset)
		begin
			if(reset)
				count<=4'd0;
			else if(clk_up)
				count<=(count==4'd9)?4'd0:count+4'd1;
			else
				count<=(count==4'd0)?4'd9:count-4'd1;
		end

		always@(count or latch or reset)
		begin
			if(reset)
				shown=4'd0;
			else if(~latch)
				shown=count;
		end

		function[6:0] seg_code;
			input[3:0] d;
			begin
				case(d)
					4'd0:seg_code=7'b0111111;
					4'd1:seg_code=7'b0000110;
					4'd2:seg_code=7'b1011011;
					4'd3:seg_code=7'b1001111;
					4'd4:seg_code=7'b1100110;
					4'd5:seg_code=7'b1101101;
					4'd6:seg_code=7'b1111101;
					4'd7:seg_code=7'b0000111;
					4'd8:seg_code=7'b1111111;
					default:seg_code=7'b1101111;
				endcase
			end
		endfunction
endmodule