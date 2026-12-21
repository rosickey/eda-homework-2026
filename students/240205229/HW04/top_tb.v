module cd4028_tb;
	reg  [3:0] bcd;
	wire [9:0] y;
	wire clk;
	integer i;
	integer err;

	clk_gen u_clk (clk);
	cd4028 u_dec (bcd[0],bcd[1],bcd[2],bcd[3],y);	// bcd[0] 接 a0 ... bcd[3] 接 a3

	function [9:0] expect_y;
		input [3:0] v;
		begin
			if(v<10)
				expect_y=10'b0000_0000_01<<v;
			else
				expect_y=10'b0;
		end
	endfunction

	initial begin
		$dumpfile("wave.vcd");
		$dumpvars();
		err=0;

		$display( );
		for(i=0;i<16;i=i+1)
		begin
			bcd=i;				// i 是 integer, 赋值时自动截成低 4 位
			#20;
			if(y!==expect_y(bcd))
			begin
				err=err+1;
				$display("ERROR: bcd=%b -> y=%b, 期望 %b",bcd,y,expect_y(bcd));
			end
			else
				$display("OK   : bcd=%0d (%b) -> y=%b",bcd,bcd,y);
		end

		$display( );
		bcd=4'd0;
		#20;
		for(i=0;i<10;i=i+1)
		begin
			@(posedge clk);
			bcd=bcd+1'b1;
			#5 $display("clk@%0t : bcd=%b -> y=%b",$time,bcd,y);
		end

		if(err==0)
			$display( );
		else
			$display( );

		$finish;
	end
endmodule