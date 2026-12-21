module top_tb;
    wire CPU;
    reg CPD;
    reg RESET;
    reg LE;
    reg TE;
    wire CARRY;
    wire BORROW;
    wire [6:0] SEG;

    clk_gen u_clk_gen(CPU);
    cd40110 u_cd40110(CPU, CPD, RESET, LE, TE, CARRY, BORROW, SEG);

    initial
    begin
        $dumpfile("cd40110");
        $dumpvars();
        CPD = 1'b0;
        RESET = 1'b1;
        LE = 1'b0;
        TE = 1'b0;
        #5 RESET = 1'b0;
        #2 CPD = 1'b1;
        #2 CPD = 1'b0;
        #56 LE = 1'b1;
        #30 LE = 1'b0;
        #20 TE = 1'b1;
        #30 TE = 1'b0;
        #300 $finish;
    end
endmodule