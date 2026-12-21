`timescale 1ns/1ns

module cd4028 (
    input a,
    input b,
    input c,
    input d,
    input en,
    input reset,
    output [9:0] q
);
    wire [3:0] bcd;

    assign bcd = {d, c, b, a};

    assign q = (!en || reset) ? 10'b0000000000 :
               (bcd == 4'd0)  ? 10'b0000000001 :
               (bcd == 4'd1)  ? 10'b0000000010 :
               (bcd == 4'd2)  ? 10'b0000000100 :
               (bcd == 4'd3)  ? 10'b0000001000 :
               (bcd == 4'd4)  ? 10'b0000010000 :
               (bcd == 4'd5)  ? 10'b0000100000 :
               (bcd == 4'd6)  ? 10'b0001000000 :
               (bcd == 4'd7)  ? 10'b0010000000 :
               (bcd == 4'd8)  ? 10'b0100000000 :
               (bcd == 4'd9)  ? 10'b1000000000 :
                                 10'b0000000000;
endmodule