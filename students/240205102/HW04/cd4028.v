module cd4028(clk,reset,enable,a,b,c,d,q);
	input clk,reset,enable;
	input a,b,c,d;
	output [9:0] q;
	reg [3:0] bcd;
	always@(posedge clk or posedge reset)
	begin
		if(reset)
			bcd<=0;
		else	if(enable)	
			bcd<={d,c,b,a};
	end				
	assign q= enable ? (10'b0000_0000_01<<bcd) : 10'b0000_0000_00;
endmodule