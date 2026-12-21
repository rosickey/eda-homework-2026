module two();
	wire clk;
	reg  reset;
	reg  enable;
	reg  [3:0] bcd;
	wire [9:0] q;
	clk_gen u_clk_gen(clk);
	cd4028  u_cd4028(clk, reset, enable, bcd[0], bcd[1], bcd[2], bcd[3], q);
	initial
	begin
		$dumpfile("28dmzh.vcd");
		$dumpvars();
		reset  = 1'b1;
		enable = 1'b0;
		#25  reset  = 1'b0;
		#50  enable = 1'b1;
		#260 enable = 1'b0;
		#60  enable = 1'b1;
		#100 reset  = 1'b1;
		#40  reset  = 1'b0;
		#100 $finish;
	end
	initial
	begin
		bcd = 4'd0;
		#80;
		forever @(negedge clk)
			if(bcd==9)
				bcd = 4'd0;
			else
				bcd = bcd+1;
	end
endmodule
