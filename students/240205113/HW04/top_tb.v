module top_tb;
	wire clk;
	reg [3:0] bcd;
	wire [9:0] q;

	clk_gen u_clk_gen (clk);
	cd4028 u_cd4028 (bcd, q);

	initial
	begin
		$dumpfile("wave.vcd");
		$dumpvars(0,top_tb);
		bcd = 4'd0;
		repeat(15)
		begin
			@(negedge clk);
			bcd = bcd + 4'd1;
		end
		@(negedge clk);
		$finish;
	end
endmodule
