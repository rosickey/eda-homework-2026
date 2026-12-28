module top_tb;
    wire clk_up;
    reg clk_down;
    reg reset;
    reg LE;
    reg TE;
    wire CARRY;
    wire BORROW;
    wire [6:0] SEG;

    clk_gen u_clk_gen(clk_up);
    cd40110 u_cd40110(clk_up, clk_down, reset, LE, TE, CARRY, BORROW, SEG);

    initial
    begin
        $dumpfile("done");
        $dumpvars();
        clk_down = 1'b0;
        reset = 1'b1;
        LE = 1'b0;
        TE = 1'b0;
        #5 reset = 1'b0;
        #20 clk_down = 1'b1;
        #2 clk_down = 1'b0;
        #80 LE = 1'b1;
        #30 LE = 1'b0;
        #20 TE = 1'b1;
        #40 TE = 1'b0;
        #400 $finish;
    end
endmodule