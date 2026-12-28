`timescale 1ns / 1ns

module DE1_SoC(
    input  wire       CLOCK_50,
    input  wire [9:0] SW,
    input  wire [3:0] KEY_N,
    output wire [9:0] LEDR,
    output wire [6:0] HEX0_N,
    output wire [6:0] HEX1_N,
    output wire [6:0] HEX2_N,
    output wire [6:0] HEX3_N,
    output wire [6:0] HEX4_N,
    output wire [6:0] HEX5_N
);

    wire a, b, c, d, e, f, g;

    cd4511 u_cd4511 (
        .A (1'b0),
        .B (SW[0]),
        .C (SW[1]),
        .D (SW[2]),
        .a (a),
        .b (b),
        .c (c),
        .d (d),
        .e (e),
        .f (f),
        .g (g)
    );

    assign LEDR    = 10'b00_0000_0000;
    assign HEX0_N  = ~{g, f, e, d, c, b, a};
    assign HEX1_N  = 7'b111_1111;
    assign HEX2_N  = 7'b111_1111;
    assign HEX3_N  = 7'b111_1111;
    assign HEX4_N  = 7'b111_1111;
    assign HEX5_N  = 7'b111_1111;

endmodule
