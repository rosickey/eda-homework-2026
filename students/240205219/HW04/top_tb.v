module top_tb;
    	reg A,B,C,D;
    	wire [9:0] Y;

    	cd4028 u_cd4028(A,B,C,D,Y);

    	initial
    	begin
        		$dumpfile("done");
        		$dumpvars();

        		{D,C,B,A}=4'b0000;
        		#10 {D,C,B,A}=4'b0001;
        		#10 {D,C,B,A}=4'b0010;
        		#10 {D,C,B,A}=4'b0011;
        		#10 {D,C,B,A}=4'b0100;
        		#10 {D,C,B,A}=4'b0101;
       		#10 {D,C,B,A}=4'b0110;
        		#10 {D,C,B,A}=4'b0111;
        		#10 {D,C,B,A}=4'b1000;
        		#10 {D,C,B,A}=4'b1001;
        		#10 {D,C,B,A}=4'b1010;   
        		#10 $finish;
    	end
endmodule