`timescale 1ns/1ps

// HDLBoard virtual-board wrapper.
// HDLBoard provides an optional CLOCK_500Hz input for interactive designs.
// Using 500 Hz lets the one-second running-light step work in the browser.
// For a real DE1-SoC board use DE1_SoC.v with CLOCK_50.
module DE1_SoC_sim (
    input  wire        CLOCK_50,
    input  wire        CLOCK_500Hz,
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
    // 500 Hz / 500 = 1 Hz.
    DE1_SoC #(
        .DIV_1S(26'd499)
    ) u_flow_led (
        .CLOCK_50(CLOCK_500Hz),
        .SW(SW),
        .KEY_N(KEY_N),
        .LEDR(LEDR),
        .HEX0_N(HEX0_N),
        .HEX1_N(HEX1_N),
        .HEX2_N(HEX2_N),
        .HEX3_N(HEX3_N),
        .HEX4_N(HEX4_N),
        .HEX5_N(HEX5_N)
    );
endmodule