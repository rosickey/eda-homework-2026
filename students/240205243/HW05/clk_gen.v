module clk_gen(
    input clk_50m,
    output reg clk_slow
);
reg [25:0] cnt;
// 50M 分频，大约 100ms 一个周期
always @(posedge clk_50m)
begin
    if(cnt == 2499999)
    begin
        cnt <= 0;
        clk_slow <= ~clk_slow;
    end
    else
        cnt <= cnt + 1;
    end
endmodule