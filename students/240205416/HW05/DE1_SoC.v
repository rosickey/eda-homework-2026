module DE1_SoC (
    input  wire        CLOCK_50,
    input  wire [9:0]  SW,
    input  wire [3:0]  KEY_N,
    output wire [9:0]  LEDR,
    output wire [6:0]  HEX0_N,
    output wire [6:0]  HEX1_N,
    output wire [6:0]  HEX2_N,
    output wire [6:0]  HEX3_N,
    output wire [6:0]  HEX4_N,
    output wire [6:0]  HEX5_N
);
   wire a,b,c,d,e,f,g;
    assign LEDR = 10'b0000000000;
    cd4511 u_cd4511(
        1'b0,
        SW[0],
        SW[1],
        SW[2],
        a,b,c,d,e,f,g
    );
    assign HEX0_N = ~{g,f,e,d,c,b,a};
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;
endmodule