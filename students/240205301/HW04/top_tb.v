module test_40110;
		wire clk;
		wire clk_up,clk_down;
		reg reset,latch,disp_en,up;
		wire carry,borrow;
		wire[3:0] q;
		wire[6:0] seg;
		clk_gen u_clk(clk);
		assign clk_up=clk&up;
		assign clk_down=clk&~up;
		cd40110 u_40110(clk_up,clk_down,reset,latch,disp_en,carry,borrow,q,seg);
		initial begin
				$dumpfile("done");
				$dumpvars();
				$monitor("at %t,q=%d,seg=%b,carry=%b,borrow=%b",$time,q,seg,carry,borrow);
		end
		initial begin
				reset=1;latch=0;disp_en=1;up=1;
				#20 reset=0;
				#250 up=0;
				#200 up=1;
				#150 latch=1;
				#100 latch=0;
				#100 disp_en=0;
				#100 disp_en=1;
				#50 reset=1;
				#20 $finish();
		end
endmodule