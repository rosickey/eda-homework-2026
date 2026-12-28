module cd4511(d, seg_n);
input [3:0] d;
output [6:0] seg_n;

assign seg_n = (d==4'd0) ? 7'b1000000 :
               (d==4'd2) ? 7'b0100100 :
               (d==4'd4) ? 7'b0011001 :
               (d==4'd8) ? 7'b0000000 :
               7'b1111111;

endmodule