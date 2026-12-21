`timescale 1ns/1ps

module top_tb;
    reg clk_up, clk_down;
    reg reset, toggle_enable_n, latch_enable;
    wire [6:0] seg;
    wire carry_n, borrow_n;
    wire [3:0] q;

    cd40110 u_40110(clk_up, clk_down, reset, toggle_enable_n, latch_enable,
                    seg, carry_n, borrow_n, q);

    initial begin
        $dumpfile("done.vcd");
        $dumpvars(0, top_tb);
        $monitor("at %t,q=%d,seg=%b,carry_n=%b,borrow_n=%b",
                 $time, q, seg, carry_n, borrow_n);
    end

    initial begin
        clk_up = 0;
        clk_down = 0;
        reset = 1;
        toggle_enable_n = 1;
        latch_enable = 0;

        #20 reset = 0;

        #10 toggle_enable_n = 0;
        repeat (12) begin
            #10 clk_up = 1;
            #10 clk_up = 0;
        end

        latch_enable = 1;
        repeat (3) begin
            #10 clk_up = 1;
            #10 clk_up = 0;
        end
        #10 latch_enable = 0;
        #10;

        toggle_enable_n = 1;
        repeat (2) begin
            #10 clk_up = 1;
            #10 clk_up = 0;
        end
        #10 toggle_enable_n = 0;
        #10;

        repeat (6) begin
            #10 clk_down = 1;
            #10 clk_down = 0;
        end

        latch_enable = 1;
        #10 reset = 1;
        #20 reset = 0;
        #10 latch_enable = 0;
        #20 $finish;
    end
endmodule