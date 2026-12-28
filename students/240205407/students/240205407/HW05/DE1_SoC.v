module DE1_SoC(SW,LEDR,HEX0_N);
input [9:0] SW;
output [9:0] LEDR;
output [6:0] HEX0_N;

wire [6:0] seg;

cd4511 u_cd4511(
    .A(SW[0]),
    .B(SW[1]),
    .C(SW[2]),
    .D(SW[3]),
    .X(seg)
);

assign LEDR = SW;
assign HEX0_N = ~seg;

endmodule
