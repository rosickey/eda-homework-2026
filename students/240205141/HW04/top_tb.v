module top_tb;
	wire clk;
	reg [3:0] cnt;
	reg reset,inhibit;
	wire [9:0] q;
	wire a,b,c,d;

	clk_gen u_clk(clk);

	always @(posedge clk)
		cnt <= cnt + 1;

	assign {d,c,b,a} = cnt;

	cd4028 u_cd4028(a,b,c,d,reset,inhibit,q);

	initial
	begin
		cnt = 4'b0000;
		reset = 0;
		inhibit = 0;
		$dumpfile("top_tb.vcd");
		$dumpvars();
		#320 reset = 1;
		#40 reset = 0;
		inhibit = 1;
		#40 reset = 1;
		#40 reset = 0;
		#40 inhibit = 0;
		#220 $finish;
	end
endmodule
