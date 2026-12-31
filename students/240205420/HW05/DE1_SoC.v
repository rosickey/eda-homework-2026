// The real DE1-SoC top-level interface: these are the board's own pin
// names, not a stand-in for them, so this file can go straight into
// Quartus with only a pin assignment added. Every port here is optional
// for the simulator - a design that only declares SW and LEDR is a
// perfectly normal first lab.
module DE1_SoC(SW, HEX0_N);
    input [9:0] SW;
    output [6:0] HEX0_N;
    wire a, b, c, d, e, f, g;
    cd4511 u_cd4511(1'b0, SW[0], SW[1], SW[2], a, b, c, d, e, f, g);
    assign HEX0_N = ~{g, f, e, d, c, b, a};
endmodule