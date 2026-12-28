`timescale 1s/1ms

module DE1_SoC(LEDR);
    output [9:0] LEDR;

    wire clk,carry_out;
    wire [9:0] q;

    clk_gen u_clk(clk);
    cd4017 u_4017(clk,q[8],1'b0,carry_out,q);

    assign LEDR = {2'b00,q[7:0]};
endmodule
