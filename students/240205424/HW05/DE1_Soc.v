module DE1_SoC (
    input  wire [9:0]  SW,
    output wire [6:0]  HEX0_N
);

    wire a,b,c,d,e,f,g;
	cd4511 u_cd4511(1'b0,SW[0],SW[1],SW[2],a,b,c,d,e,f,g
	);
    assign HEX0_N = ~{g,f,e,d,c,b,a};
endmodule
