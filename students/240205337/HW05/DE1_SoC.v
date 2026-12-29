module DE1_SoC(CLOCK_50,SW,KEY_N,LEDR,HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N);
	input CLOCK_50;
	input [9:0] SW;
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;
	output [6:0] HEX1_N;
	output [6:0] HEX2_N;
	output [6:0] HEX3_N;
	output [6:0] HEX4_N;
	output [6:0] HEX5_N;
	wire [6:0] seg;

	cd4511 u_cd4511(1'b0,SW[0],SW[1],SW[2],1'b1,1'b1,1'b0,
		seg[0],seg[1],seg[2],seg[3],seg[4],seg[5],seg[6]);

	assign LEDR=SW;
	assign HEX0_N=seg;
	assign HEX1_N=7'b1111111;
	assign HEX2_N=7'b1111111;
	assign HEX3_N=7'b1111111;
	assign HEX4_N=7'b1111111;
	assign HEX5_N=7'b1111111;
endmodule