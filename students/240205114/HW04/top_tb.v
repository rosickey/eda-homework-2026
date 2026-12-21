module top_tb4;
	wire clk;
	wire[9:0] q;
	reg[3:0] bcd;
	reg reset,inhibit;

	clk_gen u_clk(clk);
	cd4028 u_cd4028(bcd[0],bcd[1],bcd[2],bcd[3],reset,inhibit,q);

	initial
	begin
		bcd=4'd0;reset=1;inhibit=0;
		$dumpfile("top_tb4.vcd");
		$dumpvars(0,top_tb4);
		$monitor("time = %0t, reset = %b, inhibit = %b, bcd = %0d, q[9:0] = %b",$time,reset,inhibit,bcd,q);
		#25 reset=0;
		#40 inhibit=1;
		#40 inhibit=0;
		#40 reset=1;
		#10 reset=0;
		#240 $finish;
	end

	always@(posedge clk or posedge reset)
	begin
		if(reset)
			bcd<=4'd0;
		else if(bcd==9)
			bcd<=4'd0;
		else
			bcd<=bcd+1'b1;
	end
endmodule
