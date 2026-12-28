module DE1_SoC (LEDR);
    output [9:0] LEDR;

    wire clk;
    wire reset;
    wire inhibit;
    wire carry_out;
    wire [9:0] q;

    assign reset = q[8];
    assign inhibit = 1'b0;

    clk_gen u_clk_gen(clk);
    cd4017 u_cd4017(clk, reset, inhibit, carry_out, q);

    assign LEDR = {2'b00, q[7:0]};
endmodule
