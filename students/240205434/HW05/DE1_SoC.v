module DE1_SoC(input CLOCK_50, input [9:0] SW, input [3:0] KEY_N,
    output [9:0] LEDR, output [6:0] HEX0_N, HEX1_N, HEX2_N,
    HEX3_N, HEX4_N, HEX5_N);
    wire a, b, c, d, e, f, g;
    wire [3:0] n = SW[2] ? 8 : SW[1] ? 4 : SW[0] ? 2 : 0;
    cd4511 u1 (n[0], n[1], n[2], n[3], a, b, c, d, e, f, g);
    assign HEX0_N = ~{g, f, e, d, c, b, a};
    assign {HEX5_N, HEX4_N, HEX3_N, HEX2_N, HEX1_N} = {35{1'b1}};
    assign LEDR = 10'b0;
endmodule
