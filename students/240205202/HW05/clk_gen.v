// ------------------------------------------------------------
// clk_gen.v : HDLBoard 交互仿真专用分频模块
// 输入 CLOCK_500Hz (HDLBoard 提供的 500 Hz 仿真时钟)
// N = 250 -> clk_out 每 0.5 s 翻转一次, 上升沿间隔 1 s
// 与提交版 (50 MHz, N = 25_000_000) 的 1 Hz 节拍完全等价
// ------------------------------------------------------------
module clk_gen (clk, rst, clk_out);

    input  wire       clk;
    input  wire       rst;
    output reg        clk_out;

    parameter         N = 250;             // 500 Hz / (2 * 250) = 1 Hz
    reg    [8:0]      cnt;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt     <= 9'd0;
            clk_out <= 1'b0;
        end
        else if (cnt == N - 1) begin
            cnt     <= 9'd0;
            clk_out <= ~clk_out;
        end
        else begin
            cnt     <= cnt + 9'd1;
        end
    end

endmodule
