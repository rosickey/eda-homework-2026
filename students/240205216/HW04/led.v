module led(
    input  [9:0] dec,      // CD4028 的 10 路输出
    output [7:0] led_out   // 接 8 个 LED（用 Y0～Y7）
);

assign led_out = dec[7:0];

endmodule
