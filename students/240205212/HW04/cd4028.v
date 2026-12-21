module cd4028(a,b,c,d,q);
    input a,b,c,d;
    output [9:0] q;
    wire [3:0] bcd;
    assign bcd = {d,c,b,a};
    assign q = (bcd <= 9) ? (10'b0000_0000_01 << bcd) : 10'b0000_0000_00;
endmodule
