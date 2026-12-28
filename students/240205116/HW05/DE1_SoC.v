module DE1_SoC(CLOCK_50, SW, KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);
    input CLOCK_50;
    input [9:0] SW;
    input [3:0] KEY_N;
    output [9:0] LEDR;
    output [6:0] HEX0_N;
    output [6:0] HEX1_N;
    output [6:0] HEX2_N;
    output [6:0] HEX3_N;
    output [6:0] HEX4_N;
    output [6:0] HEX5_N;

    wire clk;
    wire reset;
    wire inhibit;
    wire carry_out;
    wire [9:0] q;

    assign reset = ~KEY_N[0];
    assign inhibit = SW[0];
    assign LEDR = {2'b00, q[7:0]};

    assign HEX0_N = 7'b1111111;
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

    clk_gen_1s u1(clk);
    cd4017 u2(clk, reset, inhibit, carry_out, q);
endmodule
