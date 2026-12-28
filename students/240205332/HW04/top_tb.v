module top_tb;
    wire CLK_UP;
    reg CLK_DOWN;
    reg RESET;
    reg LE;
    reg TE;
    wire CARRY;
    wire BORROW;
    wire [6:0] SEG;

    clk_gen u_clk_gen(CLK_UP);
    cd40110 u_cd40110(CLK_UP, CLK_DOWN, RESET, LE, TE, CARRY, BORROW, SEG);

    initial
    begin
        $dumpfile("cd40110.vcd");
        $dumpvars();
        CLK_DOWN = 1'b0;
        RESET = 1'b1;
        LE = 1'b0;
        TE = 1'b0;
        #5 RESET = 1'b0;
        #2 CLK_DOWN = 1'b1;
        #2 CLK_DOWN = 1'b0;
        #12 CLK_DOWN = 1'b1;
        #1 CLK_DOWN = 1'b0;
        #1 CLK_DOWN = 1'b1;
        #1 CLK_DOWN = 1'b0;
        #1 CLK_DOWN = 1'b1;
        #1 CLK_DOWN = 1'b0;
        #1 CLK_DOWN = 1'b1;
        #1 CLK_DOWN = 1'b0;
        #37 LE = 1'b1;
        #30 LE = 1'b0;
        #20 TE = 1'b1;
        #30 TE = 1'b0;
        #300 $finish;
    end
endmodule