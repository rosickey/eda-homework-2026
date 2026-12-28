// The real DE1-SoC top-level interface: these are the board's own pin
// names, not a stand-in for them, so this file can go straight into
// Quartus with only a pin assignment added. Every port here is optional
// for the simulator - a design that only declares SW and LEDR is a
// perfectly normal first lab.
module DE1_SoC (
    input  wire        CLOCK_50,
    input  wire [9:0]  SW,
    input  wire [3:0]  KEY_N,
    output wire [9:0]  LEDR,
    output wire [6:0]  HEX0_N,
    output wire [6:0]  HEX1_N,
    output wire [6:0]  HEX2_N,
    output wire [6:0]  HEX3_N,
    output wire [6:0]  HEX4_N,
    output wire [6:0]  HEX5_N
);
    wire a, b, c, d, e, f, g;

    // CD4511 inputs are A3 A2 A1 A0 (A3 is the 8's bit). A0 is tied low,
    // and the three switches drive A1, A2 and A3, so:
    // SW[2:0] = 000 -> 0, 001 -> 2, 010 -> 4, 100 -> 8.
    cd4511 u_cd4511 (
        1'b0, SW[0], SW[1], SW[2],
        a, b, c, d, e, f, g
    );

    // The CD4511 outputs are active high and ordered a..g. DE1-SoC's
    // HEX0_N is active low, with bit 0 = a and bit 6 = g.
    assign HEX0_N = ~{g, f, e, d, c, b, a};

    // Keep the remaining seven-segment displays off.
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

    // LEDR still mirrors the switches; the display uses SW[2:0].
    assign LEDR = SW;
endmodule
