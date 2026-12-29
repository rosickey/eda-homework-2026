module DE1_SoC (
    input  wire       CLOCK_500Hz,
    output wire [9:0] LEDR
);
    wire       clk_1s;
    wire       carry_out;
    wire [9:0] q;
    wire       cd_rst;
    reg        rst = 1'b1;

    always @(posedge CLOCK_500Hz) begin
        rst <= 1'b0;
    end

    clk_gen_1s u_clk(CLOCK_500Hz, clk_1s);
    assign cd_rst = rst | q[8];
    cd4017 u_cd4017(clk_1s, cd_rst, 1'b0, carry_out, q);

    assign LEDR[7:0] = q[7:0];
    assign LEDR[9:8] = 2'b00;
endmodule
