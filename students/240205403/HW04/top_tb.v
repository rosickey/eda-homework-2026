module top_tb;
		wire clk;
		reg clr,ld,up_down;
		reg en1,en2;
		reg[3:0] d;
		wire[3:0] q;
		clk_gen u_clk(clk);
		cd40110  u_40110(clk,clr,ld,up_down,en1,en2,d,q);
		initial begin
			$dumpfile("done");
			$dumpvars();
		end
		initial  begin
			clr=1;ld=0;up_down=1;en1=1;en2=1;d=6;
			#20 clr=0;
			#250 up_down=0;
			#100 up_down=1;
			#50 ld=1;
			#20 ld=0;
			#100 en1=0;
			#100 en1=1;
			#100 en2=0;
			#100 en2=1;
			#100 clr=1;
			#300 $finish();
	end
endmodule