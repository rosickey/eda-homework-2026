module cd40110(clk,clr,up_down,q);
		input clk,clr,up_down;
		output [3:0] q;
		reg [3:0] count;
		always@(posedge clk)
		begin
				if(clr)
					count <= 4'b0000;
				else if(up_down)
				begin
						if(count == 4'b1001)
								count <= 4'b0000;
						else
								count <= count + 1;
				end
				else
				begin
						if(count == 4'b0000)
								count <= 4'b1001;
						else
								count <= count - 1;
				end
		end
		assign q = count;
endmodule
