`timescale 1ns/1ns
module top_tb;
    reg reset;
    reg latch;
    wire clk;
    wire carry_a;
    wire carry_b;
    wire borrow_a;
    wire borrow_b;
    wire [6:0] seg_a;
    wire [6:0] seg_b;

    clk_gen u_clk_gen(clk);
    cd40110 u_a(clk,latch,reset,carry_a,borrow_a,seg_a);
    cd40110 u_b(carry_a,latch,reset,carry_b,borrow_b,seg_b);

    initial
    begin
        $dumpfile("top_tb.vcd");
        $dumpvars(0,top_tb);
        reset=1;
        latch=0;
        #5 reset=0;
        #2000 $finish;
    end
endmodule
