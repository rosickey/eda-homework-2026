module clk_gen(clk);
	output clk;
	reg clk;
	initial
	begin
		clk = 0;
		// HDLBoard 时间单位是 1ns：半周期 0.1s，流水灯每 0.2s 走一步
		forever #100000000 clk = ~clk;
	end
endmodule
