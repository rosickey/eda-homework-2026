`timescale 1ns/1ps
module top_tb;
    wire clk;
    reg  reset;
    reg  inhibit;
    reg  [3:0] bcd;
    wire [9:0] y;

    initial begin
        reset = 1'b1;
        #25 reset = 1'b0;
    end

    initial begin
        inhibit = 1'b0;
        #120 inhibit = 1'b1;
        #60  inhibit = 1'b0;
    end

    clk_gen u_clk_gen (clk);
    cd4028  u_cd4028  (reset, inhibit, bcd, y);

    always @(posedge clk or posedge reset) begin
        if (reset)
            bcd <= 4'd0;
        else if (bcd == 4'd9)
            bcd <= 4'd0;
        else
            bcd <= bcd + 1'b1;
    end

    initial begin
        $dumpfile("top_tb.vcd");
        $dumpvars;
        #400;
        $finish;
    end
endmodule
