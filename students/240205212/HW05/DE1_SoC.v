`timescale 1s/1ms

module DE1_SoC(LEDR);
    output [9:0] LEDR;

    wire pulse_clk;
    wire carry;
    wire [9:0] onehot;

    // 由课堂订正的 clk_gen.v 产生 1s 方波
    clk_gen clock_unit(pulse_clk);

    // 计数到 q[8] 时自复位，形成 8 个 LED 的循环流水
    cd4017 decade_unit(pulse_clk, onehot[8], 1'b0, carry, onehot);

    assign LEDR[1:0] = 2'b00;
    assign LEDR[9:2] = onehot[7:0];
endmodule
