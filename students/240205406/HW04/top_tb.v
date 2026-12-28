module test_40110;
wire clk;
wire [3:0] q;
reg clr, up_down;

clk_gen u_clk(clk);
cd40110 u_40110(clk, clr, up_down, q);

initial begin
    $dumpfile("40110");
    $dumpvars();
    //$monitor("at %t,q=%d", $time, q);
end

initial begin
    clr = 1; up_down = 1;
    #20 clr = 0;
    #250 up_down = 0;
    #100 up_down = 1;
    #100 clr = 1;
    #20 $finish();
end
endmodule
