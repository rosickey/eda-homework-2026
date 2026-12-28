module DE1_SoC (CLOCK_50,SW,KEY_N,LEDR,HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N);
		input CLOCK_50; input [9:0] SW; input [3:0] KEY_N;
		output [9:0] LEDR; output [6:0] HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N;
		wire [3:0] bcd; wire a,b,c,d,e,f,g;
		assign bcd = {SW[2], SW[1]&~SW[2], SW[0]&~SW[1]&~SW[2], 1'b0};
		cd4511 u_cd4511 (bcd[0],bcd[1],bcd[2],bcd[3],a,b,c,d,e,f,g);
		assign LEDR = SW;
		assign HEX0_N = {~g,~f,~e,~d,~c,~b,~a};
		assign {HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N} = 35'b1111111_1111111_1111111_1111111_1111111;
endmodule
