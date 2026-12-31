module clk_gen(
    output reg clk
);

initial clk = 0;

// 每 5ns 翻转一次，周期就是 10ns
always #5 clk = ~clk;

endmodule
