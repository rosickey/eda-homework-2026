module cd4511(a, b, c, d, lt_n, bl_n, le, seg_a, seg_b, seg_c, seg_d, seg_e, seg_f, seg_g);
    input a, b, c, d;
    input lt_n, bl_n, le;
    output seg_a, seg_b, seg_c, seg_d, seg_e, seg_f, seg_g;

    reg [6:0] seg;
    wire [3:0] bcd;

    assign bcd = {d, c, b, a};

    always @(bcd or lt_n or bl_n or le) begin
        if (lt_n == 1'b0) begin
            seg = 7'b1111111;
        end else if (bl_n == 1'b0) begin
            seg = 7'b0000000;
        end else if (le == 1'b1) begin
            seg = seg;
        end else begin
            case (bcd)
                4'd0: seg = 7'b0111111;
                4'd1: seg = 7'b0000110;
                4'd2: seg = 7'b1011011;
                4'd3: seg = 7'b1001111;
                4'd4: seg = 7'b1100110;
                4'd5: seg = 7'b1101101;
                4'd6: seg = 7'b1111101;
                4'd7: seg = 7'b0000111;
                4'd8: seg = 7'b1111111;
                4'd9: seg = 7'b1101111;
                default: seg = 7'b0000000;
            endcase
        end
    end

    assign {seg_g, seg_f, seg_e, seg_d, seg_c, seg_b, seg_a} = seg;

endmodule
