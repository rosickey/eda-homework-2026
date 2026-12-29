// cd4511 BCD-七段译码器（共阴，段输出低有效）
// 输出顺序 {g,f,e,d,c,b,a}
module cd4511(
    input  [3:0] din,
    output reg [6:0] seg
);
    always @(*) begin
        case (din)
            4'd0: seg = {1'b1, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0};
            4'd1: seg = {1'b1, 1'b1, 1'b1, 1'b1, 1'b0, 1'b0, 1'b1};
            4'd2: seg = {1'b0, 1'b1, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0};
            4'd3: seg = {1'b0, 1'b1, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0};
            4'd4: seg = {1'b0, 1'b0, 1'b1, 1'b1, 1'b0, 1'b0, 1'b1};
            4'd5: seg = {1'b0, 1'b0, 1'b1, 1'b0, 1'b0, 1'b1, 1'b0};
            4'd6: seg = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b1, 1'b0};
            4'd7: seg = {1'b0, 1'b1, 1'b1, 1'b1, 1'b1, 1'b0, 1'b0};
            4'd8: seg = {1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0};
            4'd9: seg = {1'b0, 1'b0, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0};
            default: seg = {1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1};
        endcase
    end
endmodule
