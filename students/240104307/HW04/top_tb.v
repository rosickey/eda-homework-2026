`timescale 1s/100ms
module top_tb();
    reg  [3:0] bcd;
    wire       clk;
    wire [9:0] y1;
    wire [9:0] y2;

    clk_gen_1s u_clk_gen(clk);
    cd4028 u_cd4028_1(bcd, y1);
    cd4028 u_cd4028_2(bcd, y2);

    initial
    begin
        bcd = 4'd0;
    end

    always @(posedge clk)
    begin
        bcd <= bcd + 4'd1;
    end

    initial
    begin
        $dumpfile("cd4028_tb.vcd");
        $dumpvars(0, top_tb);
        #20;
        $stop;
    end
endmodule