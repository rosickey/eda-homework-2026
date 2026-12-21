`timescale 1ns/1ps
module top_tb;
    wire clk;
    reg  reset;
    reg  inhibit;
    wire [3:0] bcd;
    wire [9:0] y;
    wire out_0, out_1, out_2, out_3, out_4;
    wire out_5, out_6, out_7, out_8, out_9;

    initial begin
        reset = 1'b1;
        #25 reset = 1'b0;
    end

    initial begin
        inhibit = 1'b0;
        #120 inhibit = 1'b1;
        #60  inhibit = 1'b0;
    end

    clk_gen  u_clk_gen  (clk);
    bcd_cnt  u_bcd_cnt  (clk, reset, bcd);
    cd4028   u_cd4028   (reset, inhibit, bcd, y);

    led u_led_0 (y[0], out_0);
    led u_led_1 (y[1], out_1);
    led u_led_2 (y[2], out_2);
    led u_led_3 (y[3], out_3);
    led u_led_4 (y[4], out_4);
    led u_led_5 (y[5], out_5);
    led u_led_6 (y[6], out_6);
    led u_led_7 (y[7], out_7);
    led u_led_8 (y[8], out_8);
    led u_led_9 (y[9], out_9);

    initial begin
        $dumpfile("top_tb.vcd");
        $dumpvars;
        #400;
        $finish;
    end
endmodule
