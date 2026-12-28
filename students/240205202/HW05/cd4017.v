// ------------------------------------------------------------
// cd4017.v : CD4017 十进制计数器 / 脉冲分配器
// rst : Master Reset, 高电平异步清零, 清零后 Q0 = 1
// inh : Inhibit, 高电平禁止计数 (低电平时 CLK 上升沿加一)
// q   : Q0 ~ Q9 十进制 one-hot 输出
// cout: 进位输出, 计数 0~4 时为 1, 5~9 时为 0
// ------------------------------------------------------------
module cd4017 (clk, rst, inh, q, cout);

    input  wire         clk;
    input  wire         rst;
    input  wire         inh;
    output reg  [9:0]   q;
    output reg          cout;

    reg [3:0] cnt;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt <= 4'd0;
        end
        else if (inh == 1'b0) begin
            if (cnt == 4'd9)
                cnt <= 4'd0;
            else
                cnt <= cnt + 4'd1;
        end
    end

    always @(*) begin
        case (cnt)
            4'd0: q = 10'b0000000001;
            4'd1: q = 10'b0000000010;
            4'd2: q = 10'b0000000100;
            4'd3: q = 10'b0000001000;
            4'd4: q = 10'b0000010000;
            4'd5: q = 10'b0000100000;
            4'd6: q = 10'b0001000000;
            4'd7: q = 10'b0010000000;
            4'd8: q = 10'b0100000000;
            4'd9: q = 10'b1000000000;
            default: q = 10'b0000000001;
        endcase
    end

    always @(*) begin
        if (cnt <= 4'd4)
            cout = 1'b1;
        else
            cout = 1'b0;
    end

endmodule
