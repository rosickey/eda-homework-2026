module top_tb;
	wire clk;
	reg  reset;
	reg  start;
	reg  [3:0] bcd;      
	wire [9:0] dec;      

	clk_gen u_clk_gen(clk);


	always@(posedge clk or posedge reset)
	begin
		if(reset)
			bcd <= 4'd0;
		else if(bcd == 4'd9)
			bcd <= 4'd0;
		else
			bcd <= bcd + 1'b1;
	end
	cd4028 u_cd4028(reset, start, bcd, dec);

	initial begin
		$dumpfile("wave.vcd");
		$dumpvars();
		reset = 1'b1;
		start = 1'b0;
		#25;
		reset = 1'b0;
		#25;
		start = 1'b1;      
		#1000;
		$finish;
	end

endmodule
