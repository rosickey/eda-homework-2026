`timescale 1ns / 1ns
module cd4028(a,b,c,d,q);
    input a,b,c,d;
    output [9:0] q;
    wire [3:0] bcd;
    assign bcd = {d,c,b,a};
    assign q = (bcd <= 4'd9) ? (10'b0000000001 << bcd) : 10'b0000000000;
endmodule
