module DE1_SoC(CLOCK_50,SW,KEY_N,LEDR,HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N);
		input CLOCK_50;
		input[9:0] SW;
		input[3:0] KEY_N;
		output[9:0] LEDR;
		output[6:0] HEX0_N;
		output[6:0] HEX1_N;
		output[6:0] HEX2_N;
		output[6:0] HEX3_N;
		output[6:0] HEX4_N;
		output[6:0] HEX5_N;
		wire a,b,c,d,e,f,g;

		cd4511 u_cd4511(SW[0],SW[1],SW[2],SW[3],a,b,c,d,e,f,g);

		assign LEDR=SW;
		assign HEX0_N={~g,~f,~e,~d,~c,~b,~a};
		assign HEX1_N=7'b1111111;
		assign HEX2_N=7'b1111111;
		assign HEX3_N=7'b1111111;
		assign HEX4_N=7'b1111111;
		assign HEX5_N=7'b1111111;
endmodule
