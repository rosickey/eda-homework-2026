module DE1_SoC(SW, HEX0_N);
    input  [9:0] SW;
    output [6:0] HEX0_N;

    wire sa, sb, sc, sd, se, sf, sg;

    cd4511 u_cd4511(
        1'b0, SW[0], SW[1], SW[2],
        sa, sb, sc, sd, se, sf, sg
    );

    assign HEX0_N = {~sg, ~sf, ~se, ~sd, ~sc, ~sb, ~sa};
endmodule