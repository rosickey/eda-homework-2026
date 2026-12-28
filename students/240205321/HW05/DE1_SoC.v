module DE1_SoC(CLOCK_50,SW,KEY_N,LEDR,HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N);
input CLOCK_50;input [9:0] SW;input [3:0] KEY_N;
output [9:0] LEDR;output [6:0] HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N;
wire [6:0] seg;
assign LEDR=SW;
assign {HEX5_N,HEX4_N,HEX3_N,HEX2_N,HEX1_N}=35'h7FFFFFFFF;
assign HEX0_N=~seg;
cd4511 u_cd4511(1'b0,SW[0],SW[1],SW[2],1'b0,1'b1,1'b1,seg);
endmodule
