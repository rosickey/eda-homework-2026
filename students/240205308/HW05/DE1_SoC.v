module DE1_SoC(
    input [2:0] SW,
    output [6:0] HEX0_N
);
    wire [6:0] seg;
    cd4511 u1(1'b0, SW[0], SW[1], SW[2],
              seg[0], seg[1], seg[2], seg[3], seg[4], seg[5], seg[6]);
    assign HEX0_N = ~seg;
endmodule