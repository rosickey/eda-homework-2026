module clk_gen(output reg clk);
	initial
	begin
		clk=0;
		forever #5000000 clk=~clk;
	end
endmodule
