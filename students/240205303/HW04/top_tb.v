module top_tb;
wire clk;
wire [6:0] seg;
wire co;
reg up_down,en,rst,load;
reg [3:0] d;
clk_gen u_clk(clk);
cd40110 u_dut(clk,up_down,en,rst,load,d,seg,co);
initial
begin
    $dumpfile("done.vcd");
    $dumpvars(0);
    rst=1; up_down=1; en=0; load=1; d=4'd3;
    #20 rst=0;
    #100;
    load=0; d=4'd5;
    #20 load=1;
    #100;
    up_down=0;
    #200;
    en=1;
    #50;
    en=0;
    $finish;
end
endmodule