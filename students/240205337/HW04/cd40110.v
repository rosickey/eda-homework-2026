`timescale 1ns/1ps

module cd40110 (
    input  wire       clk_up,
    input  wire       clk_down,
    input  wire       reset,
    input  wire       toggle_enable_n,
    input  wire       latch_enable,
    output reg  [6:0] seg,
    output reg        carry_n,
    output reg        borrow_n,
    output wire [3:0] q
);

    parameter integer PULSE_WIDTH = 2;

    reg [3:0] count;
    reg [3:0] shown;
    reg       up_d, down_d;

    assign q = count;

    always @(posedge clk_up or negedge clk_up or
             posedge clk_down or negedge clk_down or posedge reset) begin
        if (reset) begin
            count    <= 4'd0;
            carry_n  <= 1'b1;
            borrow_n <= 1'b1;
            up_d     <= clk_up;
            down_d   <= clk_down;
        end else begin
            if (!toggle_enable_n && clk_up && !up_d) begin
                if (count == 4'd9) begin
                    count   <= 4'd0;
                    carry_n <= 1'b0;
                    carry_n <= #PULSE_WIDTH 1'b1;
                end else begin
                    count <= count + 4'd1;
                end
            end else if (!toggle_enable_n && clk_down && !down_d) begin
                if (count == 4'd0) begin
                    count    <= 4'd9;
                    borrow_n <= 1'b0;
                    borrow_n <= #PULSE_WIDTH 1'b1;
                end else begin
                    count <= count - 4'd1;
                end
            end

            up_d   <= clk_up;
            down_d <= clk_down;
        end
    end

    always @(count or latch_enable or toggle_enable_n or reset) begin
        if (!latch_enable && (!toggle_enable_n || reset))
            shown <= count;
    end

    always @(*) begin
        case (shown)
            4'd0: seg = 7'b0111111;
            4'd1: seg = 7'b0000110;
            4'd2: seg = 7'b1011011;
            4'd3: seg = 7'b1001111;
            4'd4: seg = 7'b1100110;
            4'd5: seg = 7'b1101101;
            4'd6: seg = 7'b1111101;
            4'd7: seg = 7'b0000111;
            4'd8: seg = 7'b1111111;
            4'd9: seg = 7'b1101111;
            default: seg = 7'b0000000;
        endcase
    end

endmodule