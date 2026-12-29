module DE1_SoC(LEDR);
	output[9:0] LEDR;

	wire clk;
	wire clk_led;
	wire carry_out;
	wire[9:0] q;
	reg[20:0] count;
	reg reset;

	clk_gen u_clk(clk);

	assign clk_led=count[20];

	always@(posedge clk or posedge reset)
	begin
		if(reset)
			count<=21'b0;
		else
			count<=count+1'b1;
	end

	cd4017 u_cd4017(clk_led,reset,1'b0,carry_out,q);

	assign LEDR[7:0]=q[7:0];
	assign LEDR[9:8]=2'b00;

	initial
	begin
		reset=1'b1;
		#40 reset=1'b0;
	end
endmodule
