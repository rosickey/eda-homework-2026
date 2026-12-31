module DE1_SoC(SW,LEDR,HEX0_N);
        input[9:0] SW;
        output[9:0] LEDR;
        output[6:0] HEX0_N;
        wire a,b,c,d,e,f,g;
        cd4511 u_cd4511(1'b0,SW[0],SW[1],SW[2],a,b,c,d,e,f,g);
        assign LEDR=SW;
        assign HEX0_N=~{g,f,e,d,c,b,a};
endmodule
