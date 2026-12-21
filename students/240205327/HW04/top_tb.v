`timescale 1ns/1ns
module top_tb;
    wire clk;
    wire [9:0] q;
    reg  reset;
    reg  inhibit;
    reg  [3:0] bcd;

    clk_gen u_clk_gen(clk);
    cd4028 u_cd4028(bcd[0], bcd[1], bcd[2], bcd[3], reset, inhibit, q);

    always @(posedge clk or posedge reset) begin
        if (reset)
            bcd <= 4'd0;
        else if (bcd == 4'd15)
            bcd <= 4'd0;
        else
            bcd <= bcd + 1'b1;
    end

    initial begin
        reset   = 1'b1;
        inhibit = 1'b0;
        bcd     = 4'd0;

        #5   reset   = 1'b0;
        #190 inhibit = 1'b1;
        #120 inhibit = 1'b0;
        #40  inhibit = 1'b1;
        #40  inhibit = 1'b0;
        #20  reset   = 1'b1;
        #20  reset   = 1'b0;
        #65  $finish;
    end

    initial begin
        $dumpfile("top_tb.vcd");
        $dumpvars;
    end
endmodule
