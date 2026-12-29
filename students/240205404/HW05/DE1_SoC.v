// The real DE1-SoC top-level interface: these are the board's own pin
// names, not a stand-in for them, so this file can go straight into
// Quartus with only a pin assignment added. Every port here is optional
// for the simulator - a design that only declares SW and LEDR is a
// perfectly normal first lab.
module DE1_SoC (SW,HEX0_N);
    input wire [9:0] SW;
    output wire [6:0] HEX0_N;
	wire sa,sb,sc,sd,se,sf,sg;
	cd4511 u_cd4511(1'b0,SW[0],SW[1],SW[2],sa,sb,sc,sd,se,sf,sg);
	assign HEX0_N = {~sg,~sf,~se,~sd,~sc,~sb,~sa};
endmodule
