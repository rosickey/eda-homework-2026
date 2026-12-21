module clk_gen(clk);
	output clk;
	reg clk;
	initial begin
		clk = 1;
	end
	always #1 clk = ~clk;
endmodule