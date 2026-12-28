module cd4511(a,b,c,d,le,bi,lt,seg);
input a;
input b;
input c;
input d;
input le;
input bi;
input lt;
output [6:0] seg;

reg [6:0] seg_r;

always @(*)
begin
    if(lt==1'b0)
        seg_r=7'b1111111;
    else if(bi==1'b0)
        seg_r=7'b0000000;
    else if(le==1'b1)
        seg_r=seg_r;
    else
    begin
        case({d,c,b,a})
            4'd0: seg_r=7'b0111111;
            4'd1: seg_r=7'b0000110;
            4'd2: seg_r=7'b1011011;
            4'd3: seg_r=7'b1001111;
            4'd4: seg_r=7'b1100110;
            4'd5: seg_r=7'b1101101;
            4'd6: seg_r=7'b1111101;
            4'd7: seg_r=7'b0000111;
            4'd8: seg_r=7'b1111111;
            4'd9: seg_r=7'b1101111;
            default: seg_r=7'b0000000;
        endcase
    end
end

assign seg=seg_r;

endmodule
