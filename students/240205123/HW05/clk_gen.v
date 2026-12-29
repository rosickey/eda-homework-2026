`timescale 1ns/1ns
module clk_gen #(
    parameter integer DIV_MAX = 500_000
) (
    input  wire clk_in,
    output reg  clk_out = 1'b0
);
    integer cnt = 0;

    always @(posedge clk_in) begin
        if (cnt >= DIV_MAX - 1) begin
            cnt     <= 0;
            clk_out <= ~clk_out;
        end else begin
            cnt     <= cnt + 1;
        end
    end
endmodule