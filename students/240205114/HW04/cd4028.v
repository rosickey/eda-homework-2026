module cd4028(a,b,c,d,reset,inhibit,q);
	input a,b,c,d,reset,inhibit;
	output reg [9:0] q;
	always@(a or b or c or d or reset or inhibit)
	begin
		if(reset)
			q = 10'b00_0000_0000;
		else if(inhibit)
			q = 10'b00_0000_0000;
		else
		begin
			case({d,c,b,a})
				4'b0000: q = 10'b00_0000_0001;
				4'b0001: q = 10'b00_0000_0010;
				4'b0010: q = 10'b00_0000_0100;
				4'b0011: q = 10'b00_0000_1000;
				4'b0100: q = 10'b00_0001_0000;
				4'b0101: q = 10'b00_0010_0000;
				4'b0110: q = 10'b00_0100_0000;
				4'b0111: q = 10'b00_1000_0000;
				4'b1000: q = 10'b01_0000_0000;
				4'b1001: q = 10'b10_0000_0000;
				default: q = 10'b00_0000_0000;
			endcase
		end
	end
endmodule
