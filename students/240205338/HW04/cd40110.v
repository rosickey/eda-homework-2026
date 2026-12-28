module cd40110(clk,up_down,en,rst,load,d,seg,co);

input clk,up_down,en,rst,load;
input [3:0] d;
output [6:0] seg;
output co;

reg [3:0] cnt;

always @(posedge clk or posedge rst or negedge load)
begin
  if (rst)       cnt <= 4'd0;
  else if (!load) cnt <= d;
  else if (!en) begin
    if (up_down)  cnt <= (cnt==4'd9) ? 4'd0 : cnt + 4'd1;
    else          cnt <= (cnt==4'd0) ? 4'd9 : cnt - 4'd1;
  end
end

assign seg = (cnt==4'd0) ? 7'b1111110 :
             (cnt==4'd1) ? 7'b0110000 :
             (cnt==4'd2) ? 7'b1101101 :
             (cnt==4'd3) ? 7'b1111001 :
             (cnt==4'd4) ? 7'b0110011 :
             (cnt==4'd5) ? 7'b1011011 :
             (cnt==4'd6) ? 7'b1011111 :
             (cnt==4'd7) ? 7'b1110000 :
             (cnt==4'd8) ? 7'b1111111 :
             (cnt==4'd9) ? 7'b1111011 : 7'b0000000;

assign co = (!en) ? ((up_down&(cnt==4'd9))|(!up_down&(cnt==4'd0))) ? 1'b0 : 1'b1 : 1'b1;

endmodule
