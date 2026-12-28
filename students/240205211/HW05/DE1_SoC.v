module DE1_SoC(CLOCK_50,LEDR);
	parameter DIV=20000;
	input CLOCK_50;
	output [9:0] LEDR;
	wire clk;
	reg clk_slow=0;
	reg [24:0] cnt=0;
	reg rst=1;
	wire [9:0] q;
	wire carry_out;
	always@(posedge clk)
	begin
		rst<=0;
		if(cnt==DIV-1)
		begin
			cnt<=0;
			clk_slow<=~clk_slow;
		end
		else
			cnt<=cnt+1;
	end
	clk_gen u_clk(clk);
	cd4017 u1(clk_slow,rst|q[8],1'b0,carry_out,q);
	assign LEDR[7:0]=q[7:0];
	assign LEDR[9:8]=2'b00;
endmodule