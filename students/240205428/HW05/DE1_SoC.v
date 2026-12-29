module DE1_SoC(
    input  wire        CLOCK_50,
    input  wire [9:0]  SW,
    input  wire [3:0]  KEY_N,
    output wire [6:0]  HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N
);
wire [3:0] bcd;
assign bcd = (SW[2:0]==3'b001) ? 4'h0 :
             (SW[2:0]==3'b010) ? 4'h2 :
             (SW[2:0]==3'b100) ? 4'h4 :
             (SW[2:0]==3'b111) ? 4'h8 : 4'hF;
wire [6:0] seg_h;
cd4511 u_cd4511(
    .LE(1'b0), .BL_n(1'b1), .LT_n(1'b1),
    .D(bcd),
    .seg_high(seg_h)
);
assign HEX0_N = ~seg_h;
assign {HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N} = {5{7'b1111111}};
endmodule
