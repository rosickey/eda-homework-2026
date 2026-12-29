// The real DE1-SoC top-level interface: these are the board's own pin
// names, not a stand-in for them, so this file can go straight into
// Quartus with only a pin assignment added. Every port here is optional
// for the simulator - a design that only declares SW and LEDR is a
// perfectly normal first lab.

module DE1_SoC (
    output wire [9:0]  LEDR
);
    wire clk;
    wire [9:0] q;
    reg  rest = 1'b1;

    clk_gen u_clk (clk);
    cd4017 u_4017 (clk, rest | q[8], 1'b0, , q);
    always @(posedge clk) rest <= 1'b0;

    assign LEDR = {2'b00, q[7:0]};
endmodule