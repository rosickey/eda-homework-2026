module cd40110(clk,clr,ld,up_down,en1,en2,d,q);
		input clk,clr,ld,up_down,en1,en2;
		input[3:0] d;
		output[3:0] q;
		reg[3:0] count;
		always@(posedge clk)
		begin
			if(clr)
				count <= 4'b0000;
			else if(ld)
				count <= d;
			else if (en1 & en2)
			begin
				if(up_down)
				begin
					if(count == 4'd9)
					count <= 4'd0;
				else
					count <= count+1;
				end
				else
				begin
				if(count == 4'd0)
					count <= 4'd9;
				else
				count <= count-1;
				end
			end
		end
		assign q=count;
endmodule