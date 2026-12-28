module DE1_SoC (
    input  wire [9:0]  SW,
    output wire [6:0]  HEX0_N
);
wire [3:0] bcd_in = SW[3] ? 4'h8 :
                    SW[2] ? 4'h4 :
                    SW[1] ? 4'h2 :
                    SW[0] ? 4'h0 : 4'hF;

wire [6:0] seg_cath;
cd4511 u_cd4511(.bcd(bcd_in), .seg(seg_cath));

assign HEX0_N = ~seg_cath;
endmodule
