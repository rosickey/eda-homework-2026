 module top_tb;
 wire clk;
 reg reset,le,blank;
 wire [3:0] q;
 wire [6:0] seg;
 clk_gen u_clk(clk);
 cd40110 u_40110(clk,1'b0,reset,le,blank,q,seg);
 initial
 begin
     $dumpfile("ok");
     $dumpvars();
     reset = 1;
     le = 0;
     blank = 0;
     #10 reset = 0;
 end
 endmodule
