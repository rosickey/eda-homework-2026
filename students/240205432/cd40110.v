module cd40110(clk,clr,up_down,te,le,co,bo,a,b,c,d,e,f,g);
              input clk,clr,up_down,te,le;
              output reg co,bo,a,b,c,d,e,f,g;
              reg [3:0] count;
              reg [3:0] disp;
              function [6:0] seg;
              input [3:0] din;
              case(din)
                      4'd0:seg=7'b1111110;
                      4'd1:seg=7'b0110000;
                      4'd2:seg=7'b1101101;
                      4'd3:seg=7'b1111001;
                      4'd4:seg=7'b0110011;
                      4'd5:seg=7'b1011011;
                      4'd6:seg=7'b1011111;
                      4'd7:seg=7'b1110000;
                      4'd8:seg=7'b1111111;
                      4'd9:seg=7'b1111011;
                      default:seg=7'b0000000;
              endcase
              endfunction
              always@(posedge clk or posedge clr)
              begin
                       if(clr) begin
                                 count<=4'd0;
                                 co<=1'b1;
                                 bo<=1'b1;
                       end
                       else if(te) begin
                               count<=count;
                               co<=1'b1;
                               bo<=1'b1;
                       end
                       else if(up_down) begin
                                  if(count==4'd9) begin
                                         count<=4'd0;
                                         co<=1'b0;
                                 end
                                 else begin
                                         count<=count+1'b1;
                                         co<=1'b1;
                                 end
                                 bo<=1'b1;
                        end
                        else begin
                                   if(count==4'd0) begin
                                          count<=4'd9;
                                          bo<=1'b0;
                                   end
                                   else begin
                                           count<=count-1'b1;
                                           bo<=1'b1;
                                   end
                                   co<=1'b1;
                        end
              end
              always@(*) 
              begin
              if(le)
                     disp=disp;
              else
                     disp=count;  
              end
              always@(*)
              begin
              {a,b,c,d,e,f,g}=seg(disp);
              end    
endmodule