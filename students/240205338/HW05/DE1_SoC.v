module DE1_SoC (
    input  wire [9:0]  SW,
    output wire [9:0]  LEDR,
    output wire [6:0]  HEX0_N,
    output wire [6:0]  HEX1_N,
    output wire [6:0]  HEX2_N,
    output wire [6:0]  HEX3_N,
    output wire [6:0]  HEX4_N,
    output wire [6:0]  HEX5_N
);

    wire a, b, c, d;
    wire seg_a, seg_b, seg_c, seg_d, seg_e, seg_f, seg_g;
    wire [6:0] seg;

    assign LEDR = SW;

    assign a = 1'b0;
    assign b = SW[1];
    assign c = SW[2];
    assign d = SW[3];

    cd4511 u1(a, b, c, d, 1'b1, 1'b1, 1'b0, seg_a, seg_b, seg_c, seg_d, seg_e, seg_f, seg_g);

    assign seg = {seg_g, seg_f, seg_e, seg_d, seg_c, seg_b, seg_a};

    assign HEX0_N = ~seg;
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

endmodule
