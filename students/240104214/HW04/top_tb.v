module top_tb;
	wire clk;
	reg [3:0] bcd;
	reg reset;
	reg inhibit;
	wire [9:0] q;

	integer i;

	initial
	begin
		reset = 1'b1;
		inhibit = 1'b0;
		bcd = 4'd0;
		#5 reset = 1'b0;
	end

	clk_gen u_clk_gen (clk);

	cd4028 u_cd4028 (bcd, reset, inhibit, q);

	initial
	begin
		for(i=0;i<16;i=i+1)
		begin
			@(negedge clk);
			bcd = i[3:0];
		end
		@(negedge clk);
		bcd = 4'd5;
		inhibit = 1'b1;
		@(negedge clk);
		inhibit = 1'b0;
		reset = 1'b1;
		@(negedge clk);
		reset = 1'b0;
		@(negedge clk);
		$finish;
	end

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars;
		#1500 $finish;
	end
endmodule
