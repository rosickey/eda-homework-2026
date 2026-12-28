module cd4028 (a,b,c,d,reset,inhibit,q);
input a,b,c,d,reset,inhibit;
output [9:0] q;
wire [3:0] count;
assign count = {d,c,b,a};
assign q = reset ? 10'b0000_0000_01 : (!inhibit ? (10'b0000_0000_01 << count) : 10'b0);
endmodule
