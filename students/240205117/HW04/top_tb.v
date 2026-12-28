`timescale 1s/1s

module top_tb;

	wire       clk;
	reg  [3:0] code;
	reg        reset;
	reg        inhibit;
	wire [9:0] q;

	clk_gen u_clk_gen(clk);

	cd4028 u_dut(code[0], code[1], code[2], code[3], reset, inhibit, q);

	always @(posedge clk) code <= code + 1'b1;

	initial begin
		$dumpfile("cd4028");
		$dumpvars();
		code = 4'd0;
		reset = 1'b0;
		inhibit = 1'b0;
		#32 reset = 1'b1;
		#8  reset = 1'b0;
		inhibit = 1'b1;
		#8  $finish;
	end

endmodule