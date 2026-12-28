`timescale 1ns/1ns
module cd40110(
    input        cpu,    // 加计数时钟上升沿
    input        cpd,    // 减计数时钟上升沿
    input        te,     // 使能：0 允许计数，1 禁止
    input        le,     // 锁存：1 锁存显示，内部继续计数
    input        cr,     // 异步清零，高电平清零
    output reg   co,     // 进位：9→0 时产生脉冲
    output reg   bo,     // 借位：0→9 时产生脉冲
    output reg [6:0] seg // a b c d e f g 七段输出
);

reg [3:0] cnt;
// 七段译码，共阴
function [6:0] bcd2seg;
    input [3:0] d;
    case(d)
        4'd0: bcd2seg = 7'b1111110;
        4'd1: bcd2seg = 7'b0110000;
        4'd2: bcd2seg = 7'b1101101;
        4'd3: bcd2seg = 7'b1111001;
        4'd4: bcd2seg = 7'b0110011;
        4'd5: bcd2seg = 7'b1011011;
        4'd6: bcd2seg = 7'b1011111;
        4'd7: bcd2seg = 7'b1110000;
        4'd8: bcd2seg = 7'b1111111;
        4'd9: bcd2seg = 7'b1111011;
        default: bcd2seg = 7'b0000000;
    endcase
endfunction

always @(posedge cr or posedge cpu or posedge cpd) begin
    if(cr) begin
        cnt <= 4'd0;
        co <= 1'b1;
        bo <= 1'b1;
    end
    else if(!te) begin
        if(cpu) begin
            if(cnt == 4'd9) begin
                cnt <= 4'd0;
                co <= 1'b0;
            end
            else begin
                cnt <= cnt + 4'd1;
                co <= 1'b1;
            end
            bo <= 1'b1;
        end
        else if(cpd) begin
            if(cnt == 4'd0) begin
                cnt <= 4'd9;
                bo <= 1'b0;
            end
            else begin
                cnt <= cnt - 4'd1;
                bo <= 1'b1;
            end
            co <= 1'b1;
        end
    end
end

always @(*) begin
    if(le)
        seg = seg;
    else
        seg = bcd2seg(cnt);
end

endmodule
