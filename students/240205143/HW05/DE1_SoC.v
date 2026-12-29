`timescale 1ns/1ps

module DE1_SoC (
    input  wire       CLOCK_50,
    input  wire [9:0] SW,
    input  wire [3:0] KEY_N,
    output wire [9:0] LEDR,
    output wire [6:0] HEX0_N,
    output wire [6:0] HEX1_N,
    output wire [6:0] HEX2_N,
    output wire [6:0] HEX3_N,
    output wire [6:0] HEX4_N,
    output wire [6:0] HEX5_N
);

    wire clk_wire;
    wire reset_wire;
    wire inhibit_wire;
    wire carry_out_wire;
    wire [9:0] q_wire;

    reg reset_reg;
    reg [23:0] div_count;
    reg led_clk;

    assign reset_wire = reset_reg;
    assign inhibit_wire = 1'b0;

    initial begin
        reset_reg = 1'b1;
        #25;
        reset_reg = 1'b0;
    end

    clk_gen u_clk_gen (clk_wire);

    always @(posedge clk_wire or posedge reset_wire) begin
        if (reset_wire) begin
            div_count <= 24'd0;
            led_clk <= 1'b0;
        end else if (div_count == 24'd499_999) begin
            div_count <= 24'd0;
            led_clk <= ~led_clk;
        end else begin
            div_count <= div_count + 1'b1;
        end
    end

    cd4017 u_cd4017 (led_clk, reset_wire, inhibit_wire, carry_out_wire, q_wire);

    assign LEDR = {2'b00, q_wire[7:0]};

    assign HEX0_N = 7'b1111111;
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

endmodule
