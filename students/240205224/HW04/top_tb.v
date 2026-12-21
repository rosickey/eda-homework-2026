module top_tb;
	wire clk;
	reg d, c, b, a;
	wire [9:0] q;
	integer i;

	clk_gen u_clk_gen(clk);
	cd4028 u_cd4028(d, c, b, a, q);

	initial
	begin
		$dumpfile("wave.vcd");
		$dumpvars;
		$display("Time | CLK | DCBA | Q9_Q0");
		$display("-----+-----+------+------------");
		$monitor("%4t |  %b  | %b%b%b%b | %b", $time, clk, d, c, b, a, q);

		{d, c, b, a} = 4'b0000;
		for (i = 1; i < 16; i = i + 1)
		begin
			@(negedge clk);
			{d, c, b, a} = i[3:0];
		end
		@(negedge clk);
		$finish;
	end
endmodule
