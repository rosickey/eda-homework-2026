module DE1_SoC (
    input  wire        CLOCK_50,
    input  wire [9:0]  SW,
    output wire [6:0]  HEX0_N);
wire A0,A1,A2,A3;
wire a,b,c,d,e,f,g;
assign A0=1'b0;
assign A1=SW[0];
assign A2=SW[1];
assign A3=SW[2];
cd4511 u_cd4511(A0,A1,A2,A3,a,b,c,d,e,f,g);
    assign HEX0_N = ~{g,f,e,d,c,b,a};
endmodule
