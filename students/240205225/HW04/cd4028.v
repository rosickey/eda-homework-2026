`timescale 1ns/1ps

module cd4028(A,B,C,D,q);
    input A,B,C,D;
    output [9:0] q;
    wire [3:0] bcd;

    assign bcd = {D,C,B,A};
    assign q = (bcd < 4'd10) ? (10'b0000_0000_01 << bcd) : 10'b0000_0000_00;
endmodule