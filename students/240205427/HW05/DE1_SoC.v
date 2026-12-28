module DE1_SoC(SW,LEDR,HEX0_N);
input[9:0] SW;
output[9:0] LEDR;
output[6:0] HEX0_N;
wire[6:0] seg;

assign LEDR = SW;
cd4511 u_cd4511 (1'b0,SW[0],SW[1],SW[2],seg);
assign HEX0_N = ~seg;

endmodule

