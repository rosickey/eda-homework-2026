module top_tb;
wire up;
    reg down;
    reg res;
    reg le;
    reg te;
    wire co;
    wire bo;
    wire [6:0] seg;
clk_gen u_clk_gen(up);
   cd40110 u_cd40110(
    .up(up_clk),
    .down(down),
    .res(res),
    .le(le),
    .te(te),
    .seg(seg),
    .co(co),
    .bo(bo)
);

    initial
    begin
        $dumpfile("cd40110.vcd");
        $dumpvars();
        down = 1'b0;
        res = 1'b1;
        le = 1'b0;
        te = 1'b0;
        #5 res = 1'b0;
        #2 down = 1'b1;
        #2 down = 1'b0;
        #12 down= 1'b1;
        #1 down = 1'b0;
        #1 down = 1'b1;
        #1 down = 1'b0;
        #1 down = 1'b1;
        #1 down = 1'b0;
        #1 down = 1'b1;
        #1 down = 1'b0;
        #37 le = 1'b1;
        #30 le = 1'b0;
        #20 te = 1'b1;
        #30 te = 1'b0;
        #300 $finish;
    end
endmodule