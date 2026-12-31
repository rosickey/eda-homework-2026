module DE1_SoC(SW, HEX0_N);
input [9:0] SW;
output [6:0] HEX0_N;
wire [3:0] din;

assign din = (SW[2:0]==3'b000) ? 4'd0 :
             (SW[2:0]==3'b001) ? 4'd2 :
             (SW[2:0]==3'b010) ? 4'd4 :
             4'd8;

cd4511 u1(din, HEX0_N);

endmodule