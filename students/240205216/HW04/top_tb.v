`timescale 1ns/1ps

module top_tb;

wire clk;
clk_gen u_clk(
    .clk(clk)
);

// 0～9 循环计数器
reg [3:0] count = 4'd0;
always @(posedge clk) begin
    if (count == 4'd9)
        count <= 4'd0;
    else
        count <= count + 4'd1;
end

wire carry_out = (count == 9);  // 到 9 的时候为 1（这里留着观察）

// CD4028：把 count（BCD）变成独热码
wire [9:0] dec;
cd4028 u_cd4028(
    .bcd(count),
    .y(dec)
);

// LED
wire [7:0] leds;
led u_led(
    .dec(dec),
    .led_out(leds)
);

// 导出波形
initial begin
    $dumpfile("top_tb.vcd");
    $dumpvars(0, top_tb);
    #200 $finish;
end

endmodule
