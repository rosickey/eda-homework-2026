module top_tb;
    reg clr;
    reg te;
    reg le;
    reg up_down;
    wire clk;
    wire a,b,c,d,e,f,g;
    wire [6:0] seg;
    assign seg = {a,b,c,d,e,f,g};
    clk_gen u_clk(clk);   
    cd40110 ucd40110(clk,clr,te,le,up_down,a,b,c,d,e,f,g);
    initial
    begin
        $dumpfile("done");
        $dumpvars();
        clr= 1'b1;
        te= 1'b1;
        le= 1'b0;
        up_down = 1'b1;
        #50;
        clr = 1'b0; 
        #20;
               te = 1'b0;
               #240;
        te = 1'b1;
        #60;
            le = 1'b1;
            te = 1'b0;
            #100;
            le = 1'b0;
            #100;
            up_down = 1'b0;
            #240;    
            clr = 1'b1;
            #40;
            clr = 1'b0;
        #1000 $finish();
        end
endmodule