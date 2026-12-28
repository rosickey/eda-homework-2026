`timescale 1ms/1ms

module DE1_SoC(LEDR);
    output [9:0] LEDR;

    wire clk;
    wire carry_out;
    wire [9:0] q;

    clk_gen u_clk_gen(clk);
    cd4017 u_cd4017(clk, q[8], 1'b0, carry_out, q);

    assign LEDR = {2'b00, q[7:0]};
endmodule
