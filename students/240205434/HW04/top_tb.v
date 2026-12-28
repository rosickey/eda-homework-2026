`timescale 1ns/1ps

module top_tb;
    wire clk, carry, borrow;
    wire [6:0] seg;
    reg clk_up, clk_down, reset, inhibit, latch_en;
    reg [6:0] code [0:9];
    integer i;
    localparam UP = 1'b0, DOWN = 1'b1;

    clk_gen u_clk (clk);
    cd40110 u_cnt (clk_up, clk_down, reset, inhibit, latch_en, carry, borrow, seg);

    task check_digit;
        input [3:0] value, shown;
        begin
            if (u_cnt.count !== value || seg !== code[shown])
                $fatal(1, "FAIL at %0t: count=%d seg=%h, expected %d and %h",
                       $time, u_cnt.count, seg, value, code[shown]);
        end
    endtask

    // 50 periods of the original 20 ns clock per half-cycle.
    task step;
        input down;
        input [3:0] value, shown;
        reg expect_carry, expect_borrow;
        begin
            repeat (50) @(negedge clk);
            expect_carry = !inhibit && !down && value == 0;
            expect_borrow = !inhibit && down && value == 9;
            clk_up = !down;
            clk_down = down;
            repeat (5) @(negedge clk);
            check_digit(value, shown);
            if (carry !== !expect_carry || borrow !== !expect_borrow)
                $fatal(1, "FAIL at %0t: carry=%b borrow=%b", $time, carry, borrow);
            repeat (45) @(negedge clk);
            clk_up = 0;
            clk_down = 0;
            if (carry !== 1'b1 || borrow !== 1'b1)
                $fatal(1, "FAIL at %0t: pulse did not end", $time);
        end
    endtask

    initial begin
        $timeformat(-9, 0, " ns", 1);
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);
        code[0] = 7'h7e; code[1] = 7'h30; code[2] = 7'h6d; code[3] = 7'h79;
        code[4] = 7'h33; code[5] = 7'h5b; code[6] = 7'h5f; code[7] = 7'h70;
        code[8] = 7'h7f; code[9] = 7'h7b;

        clk_up = 0;
        clk_down = 0;
        inhibit = 0;
        latch_en = 0;
        reset = 1;
        repeat (50) @(negedge clk);
        check_digit(0, 0);
        reset = 0;

        for (i = 1; i <= 9; i = i + 1)
            step(UP, i, i);
        step(UP, 0, 0);       // 9 -> 0, carry
        step(UP, 1, 1);
        step(DOWN, 0, 0);
        step(DOWN, 9, 9);     // 0 -> 9, borrow
        step(DOWN, 8, 8);
        step(DOWN, 7, 7);

        inhibit = 1;
        step(UP, 7, 7);
        step(DOWN, 7, 7);
        inhibit = 0;

        latch_en = 1;
        step(DOWN, 6, 7);
        step(DOWN, 5, 7);
        latch_en = 0;
        #1 check_digit(5, 5);
        step(DOWN, 4, 4);

        // Reset while latched, then release without another count pulse.
        latch_en = 1;
        repeat (50) @(negedge clk);
        reset = 1;
        repeat (50) @(negedge clk);
        check_digit(0, 4);
        reset = 0;
        latch_en = 0;
        repeat (50) @(negedge clk);
        check_digit(0, 0);
        $display("PASS: up/down, carry, borrow, inhibit, latch and reset.");
        $finish;
    end
endmodule
