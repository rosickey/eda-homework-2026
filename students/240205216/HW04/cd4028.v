module cd4028(
    input  [3:0] bcd,
    output [9:0] y
);

// BCD 是 0～9：对应输出只有一位是 1
// BCD = 10～15：十个输出全部是 0（和 CD4028 一样）
assign y = (bcd < 4'd10) ? (10'b00_0000_0001 << bcd) : 10'b00_0000_0000;

endmodule
