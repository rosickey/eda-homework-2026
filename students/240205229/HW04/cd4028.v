module cd4028(a0,a1,a2,a3,y);
	input a0,a1,a2,a3;				
	output [9:0] y;					
	wire [3:0] bcd;
	assign bcd={a3,a2,a1,a0};
	assign y=10'b0000_0000_01<<bcd;
endmodule