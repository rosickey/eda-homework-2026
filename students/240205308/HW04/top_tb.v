`timescale 1ns/1ps
module top_tb;
    reg clk=0, rst_n=0, up_down=1;
    wire tick, seg;
    wire [3:0] q;
    wire [6:0] seg_out;

    always #5 clk = ~clk;

    clk_gen u0(.clk(clk), .rst_n(rst_n), .tick(tick));
    cd40110 u1(.clk(tick), .rst_n(rst_n), .up_down(up_down), .q(q));
    led u2(.q(q), .seg(seg_out));

    initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, top_tb);

        #20 rst_n = 1;
        #120 up_down = 0;   // 9->0 减计数
        #200 $finish;
    end
endmodule