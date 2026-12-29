// The real DE1-SoC top-level interface: these are the board's own pin
// names, not a stand-in for them, so this file can go straight into
// Quartus with only a pin assignment added. Every port here is optional
// for the simulator - a design that only declares SW and LEDR is a
// perfectly normal first lab.
module DE1_SoC (SW, HEX0_N);
input [9:0] SW;
output [6:0] HEX0_N;
wire [6:0] i;
    // LEDR = SW; the first thing every student wires up.
assign HEX0_N = ~{i[0], i[1], i[2], i[3], i[4], i[5], i[6]};

    // Blank until you add your own 7-segment logic - active low, so
    // all-ones is "off".
cd4511 u0 (1'b0, SW[0], SW[1], SW[2], i);
endmodule
