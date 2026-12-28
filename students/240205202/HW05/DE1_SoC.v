// ------------------------------------------------------------
// DE1_SoC.v : HDLBoard 交互仿真专用顶层 (板型选 DE1-SoC)
// 使用 CLOCK_500Hz 替代 50 MHz 分频, 1 秒一步, 肉眼可见流水
// KEY[3:0] / HEX0..HEX5 为 HDLBoard 的 DE1-SoC 板端口名
// SW(0) / KEY(0): 复位; SW(1): 暂停(接 INH)
// LEDR[7:0] = Q0~Q7; HEX0 显示步数 0~7; HEX1 显示 COUT
// ------------------------------------------------------------
module DE1_SoC (CLOCK_500Hz, SW, KEY, LEDR, HEX0, HEX1, HEX2, HEX3, HEX4, HEX5);

    input  wire         CLOCK_500Hz;
    input  wire [9:0]   SW;
    input  wire [3:0]   KEY;
    output wire [9:0]   LEDR;
    output wire [6:0]   HEX0;
    output wire [6:0]   HEX1;
    output wire [6:0]   HEX2;
    output wire [6:0]   HEX3;
    output wire [6:0]   HEX4;
    output wire [6:0]   HEX5;

    wire                sys_rst;
    wire                cd_rst;
    wire                clk_slow;
    wire [9:0]          q;
    wire                cout;
    reg  [6:0]          hex0_seg;

    // KEY 低有效: 未按下为 1, 按下为 0
    assign sys_rst = SW[0] | (~KEY[0]);
    assign cd_rst  = sys_rst | q[8];          // Q8 接 MR, 实现 8 路循环

    // 按位置例化, 不使用 .port(port) 形式
    clk_gen u_clk_gen (CLOCK_500Hz, sys_rst, clk_slow);
    cd4017  u_cd4017  (clk_slow, cd_rst, SW[1], q, cout);

    assign LEDR[7:0] = q[7:0];
    assign LEDR[9:8] = 2'b00;

    always @(*) begin
        case (q)
            10'b0000000001: hex0_seg = 7'b1000000;   // 0
            10'b0000000010: hex0_seg = 7'b1111001;   // 1
            10'b0000000100: hex0_seg = 7'b0100100;   // 2
            10'b0000001000: hex0_seg = 7'b0110000;   // 3
            10'b0000010000: hex0_seg = 7'b0011001;   // 4
            10'b0000100000: hex0_seg = 7'b0010010;   // 5
            10'b0001000000: hex0_seg = 7'b0000010;   // 6
            10'b0010000000: hex0_seg = 7'b1111000;   // 7
            default:        hex0_seg = 7'b1000000;
        endcase
    end

    assign HEX0 = hex0_seg;
    assign HEX1 = cout ? 7'b1111001 : 7'b1000000;    // COUT=1 显示 1, 否则 0
    assign HEX2 = 7'b1111111;
    assign HEX3 = 7'b1111111;
    assign HEX4 = 7'b1111111;
    assign HEX5 = 7'b1111111;

endmodule
