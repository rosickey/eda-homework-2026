// The real DE1-SoC top-level interface: these are the board's own pin
// names, not a stand-in for them, so this file can go straight into
// Quartus with only a pin assignment added. Every port here is optional
// for the simulator - a design that only declares SW and LEDR is a
// perfectly normal first lab.
module DE1_SoC(input CLOCK_50, input [9:0] SW, input [3:0] KEY_N,
               output [9:0] LEDR, output [6:0] HEX0_N, output [6:0] HEX1_N,
               output [6:0] HEX2_N, output [6:0] HEX3_N, output [6:0] HEX4_N,
               output [6:0] HEX5_N);
    wire clk_1hz;
    wire [3:0] bcd = {SW[2], SW[1], SW[0], 1'b0};
    clk_gen u_clk_gen(CLOCK_50, KEY_N[0], clk_1hz);
    cd4511 u_cd4511(bcd, HEX0_N);
    assign LEDR = {clk_1hz, SW[8:0]};
    assign {HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N} = {35{1'b1}};
endmodule
