module cd40110(up, down, reset, carry, borrow, bcd);
	input up, down, reset;
	output carry, borrow;
	output [3:0] bcd;
	reg [3:0] count=0;

	always @(posedge up or posedge down or posedge reset)
	begin
		if(reset)
			count <= 0;
		else if(up && !down)
		begin
			if(count == 9)
				count <= 0;
			else
				count <= count + 1;
		end
		else if(down && !up)
		begin
			if(count == 0)
				count <= 9;
			else
				count <= count - 1;
		end
	end

	assign carry = (count == 9);
	assign borrow = (count == 0);
	assign bcd = count;
endmodule
