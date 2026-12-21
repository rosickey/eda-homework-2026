module cd40110(clk_up, clk_down, reset, latch, inhibit, carry_out, borrow_out, q, seg);
		input clk_up, clk_down, reset, latch, inhibit;
		output carry_out, borrow_out;
		output [3:0] q;
		output [6:0] seg;
		reg [3:0] count;
		reg [3:0] disp;
		reg [6:0] seg_reg;
		always@(posedge clk_up or posedge clk_down or posedge reset)
		begin
				if(reset)
					count <= 0;
				else if(!inhibit)
						begin
						if(clk_up)
								begin
								if(count == 9)
										count <= 0;
								else
										count <= count+1;
								end
						else
								begin
								if(count == 0)
										count <= 9;
								else
										count <= count-1;
								end
						end
		end
		always@(count or latch)
		begin
				if(!latch)
					disp = count;
		end
		always@(disp)
		begin
				case(disp)
						4'd0: seg_reg = 7'b0111111;
						4'd1: seg_reg = 7'b0000110;
						4'd2: seg_reg = 7'b1011011;
						4'd3: seg_reg = 7'b1001111;
						4'd4: seg_reg = 7'b1100110;
						4'd5: seg_reg = 7'b1101101;
						4'd6: seg_reg = 7'b1111101;
						4'd7: seg_reg = 7'b0000111;
						4'd8: seg_reg = 7'b1111111;
						4'd9: seg_reg = 7'b1101111;
						default: seg_reg = 7'b0000000;
				endcase
		end
		assign carry_out = (count == 9);
		assign borrow_out = (count == 0);
		assign q = count;
		assign seg = seg_reg;
endmodule
