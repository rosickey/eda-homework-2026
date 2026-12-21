module top_tb;
	wire       clk;
	reg  [3:0] bcd;
	wire [9:0] q;
	wire [3:0] bcd_out;
	integer i;

	clk_gen u_clk_gen (clk);
	cd4028 u_cd4028 (bcd, q, bcd_out);

	initial
		begin
			$dumpfile("cd4028.vcd");
			$dumpvars(0, top_tb);

			for(i = 0; i < 16; i = i + 1)
				begin
					bcd = i;
					#10;
				end

			#10 $finish;
		end
endmodule