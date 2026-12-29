module DE1_SoC(output wire [9:0] LEDR);
    wire clk1, co;
    wire [7:0] q;
    clk_gen u1(clk1);
    cd4017 u2(clk1, 1'b0, 1'b0, co, q);
    assign LEDR = {2'b00,q};
endmodule
