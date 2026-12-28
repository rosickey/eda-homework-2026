module cd40110(clk_up,clk_down,reset,le,blank,q,seg);
 input clk_up;
 input clk_down;
 input reset;
 input le;
 input blank;
 output reg [3:0] q;
 output reg [6:0] seg;
 reg [3:0] count;
 always @(posedge clk_up or posedge clk_down or posedge reset) begin
     if(reset) begin
         count <= 4'd0;
     end
     else if(clk_up) begin
         if(count == 4'd9)
             count <= 4'd0;
         else
             count <= count + 1;
     end
     else if(clk_down) begin
         if(count == 4'd0)
             count <= 4'd9;
         else
             count <= count - 1;
     end
 end
 always @(*) begin
     if(blank) begin
         seg = 7'b0000000;
     end
     else begin
         case(count)
             4'd0: seg = 7'b0111111;
             4'd1: seg = 7'b0000011;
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
 always @(*) begin
     if(le)
         q = q;
     else
         q = count;
 end
 endmodule
