module DE1_SoC (
    input CLOCK_50,
    input [9:0] SW,
    input [3:0] KEY_N,
    output [9:0] LEDR,
    output [6:0] HEX0_N,
    output [6:0] HEX1_N,
    output [6:0] HEX2_N,
    output [6:0] HEX3_N,
    output [6:0] HEX4_N,
    output [6:0] HEX5_N
);

    // 内部信号定义
    reg [3:0] bcd_in;      // 传给 cd4511 的 4位 BCD 码
    wire [6:0] seg_out;    // cd4511 输出的段码 (高电平亮)

    // 1. 组合逻辑：将 3 个开关的状态映射为 BCD 码
    // 注意：这里把 SW[0] 放在了最高位，SW[2] 放在了最低位，用来反转网页上开关的物理顺序
    always @(*) begin
        case ({SW[0], SW[1], SW[2]}) 
            3'b000: bcd_in = 4'd0;  // 开关全关 -> 显示 0
            3'b001: bcd_in = 4'd2;  // 只拨动0号开关 -> 显示 2
            3'b010: bcd_in = 4'd4;  // 只拨动1号开关 -> 显示 4
            3'b011: bcd_in = 4'd8;  // 拨动0号和1号开关 -> 显示 8
            default: bcd_in = 4'd0; // 其他情况默认显示 0
        endcase
    end

    // 2. 实例化 cd4511 模块 (已补全控制引脚)
    cd4511 u_cd4511 (
        .LT (1'b1),            // 接高电平，关闭灯测试
        .BI (1'b1),            // 接高电平，关闭消隐
        .LE (1'b0),            // 接低电平，开启直通模式(不锁存)
        .D  (bcd_in),          // 传入前面组合逻辑算好的 4位 BCD 码
        .Q  (seg_out)          // 输出 7 段位码
    );

    // 3. 硬件引脚连接
    // 因为 FPGA 板子上的数码管是共阳极（低电平亮），而 cd4511 输出是高电平亮
    // 所以必须取反 (~)
    assign HEX0_N = ~seg_out; 
    
    // 将其他未使用的数码管熄灭（共阳极填 1 即可熄灭）
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

    // 顺便让 LED 灯显示一下开关状态
    assign LEDR = SW;

endmodule
