module cd4511(A, B, C, D, LE, BI_N, LT_N, seg);
    input  A, B, C, D;
    input  LE;
    input  BI_N;
    input  LT_N;
    output [6:0] seg;

    reg [3:0] bcd;
    reg [6:0] seg_r;

    always @(A or B or C or D or LE)
    begin
        if(!LE)
            bcd = {D, C, B, A};
    end

    always @(*) begin
        if(!LT_N)
            seg_r = 7'b1111111;
        else if(!BI_N)
            seg_r = 7'b0000000;
        else begin
            case(bcd)
                4'd0: seg_r = 7'b0111111;
                4'd1: seg_r = 7'b0000110;
                4'd2: seg_r = 7'b1011011;
                4'd3: seg_r = 7'b1001111;
                4'd4: seg_r = 7'b1100110;
                4'd5: seg_r = 7'b1101101;
                4'd6: seg_r = 7'b1111101;
                4'd7: seg_r = 7'b0000111;
                4'd8: seg_r = 7'b1111111;
                4'd9: seg_r = 7'b1101111;
                default: seg_r = 7'b0000000;
            endcase
        end
    end

    assign seg = seg_r;
endmodule
