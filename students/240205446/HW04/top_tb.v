module top_tb;
    wire clk_up;
    reg clk_down;
    reg reset;
    reg le;
    reg te;
    wire carry;
    wire borrow;
    wire [6:0] seg;

    clk_gen u_clk_gen(clk_up);
    cd40110 u_cd40110(clk_up, clk_down, reset, le, te, carry, borrow, seg);

    initial begin
        $dumpfile("cd40110.vcd");
        $dumpvars(0, top_tb);

        clk_down = 1'b0;
        reset = 1'b1;
        le = 1'b0;
        te = 1'b0;

        #5 reset = 1'b0;
        #2 clk_down = 1'b1;
        #2 clk_down = 1'b0;
        #12 clk_down = 1'b1;
        #1 clk_down = 1'b0;
        #1 clk_down = 1'b1;
        #1 clk_down = 1'b0;
        #1 clk_down = 1'b1;
        #1 clk_down = 1'b0;
        #1 clk_down = 1'b1;
        #1 clk_down = 1'b0;
        #37 le = 1'b1;
        #30 le = 1'b0;
        #20 te = 1'b1;
        #30 te = 1'b0;
        #300 $finish;
    end
endmodule