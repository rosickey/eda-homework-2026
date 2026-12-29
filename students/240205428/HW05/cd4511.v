module cd4511(LE,BL_n,LT_n,D,seg_high);
input LE,BL_n,LT_n;
input [3:0] D;
output [6:0] seg_high;   // bit0=a ... bit6=g，高电平点亮
assign seg_high =
    (~LT_n)     ? 7'b0000000 :
    (~BL_n)     ? 7'b1111111 :
    ( LE )      ? 7'b0000000 :
    (D==4'h0)   ? 7'b0111111 :
    (D==4'h2)   ? 7'b1011011 :
    (D==4'h4)   ? 7'b1100110 :
    (D==4'h8)   ? 7'b1111111 :
                  7'b0000000;
endmodule
