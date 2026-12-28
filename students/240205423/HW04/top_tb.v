module top_tb;
	wire clk;
	reg R;
	reg TE;
	reg LE;
	reg CPu;
	reg CPd;
	wire CO;
	wire BO;
	wire a,b,c,d,e,f,g;
	clk_gen u_clk(clk);
	cd40110 uut(R, CPu, CPd, TE, LE, CO, BO, a,b,c,d,e,f,g);
	initial
	begin
    		$dumpfile("done.vcd");
    		$dumpvars(0, top_tb);
	    R = 1;
	    CPu = 0;
	    CPd = 0;
	    TE = 0;
	    LE = 0;
	    #2 R = 0;
	    repeat(10)
	    begin
	        #1 CPu = clk;
        	#1 CPu = 0;
    	end
		 LE = 1;
    		repeat(3)
    		begin
        	#1 CPu = clk;
        	#1 CPu = 0;
    	end
    	LE = 0;
    	repeat(5)
    	begin
        	#1 CPd = clk;
        	#1 CPd = 0;
    		end
   		#2 $finish;
	end
endmodule
