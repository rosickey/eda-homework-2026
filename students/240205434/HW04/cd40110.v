`timescale 1ns/1ps

// CD40110B functional model. The two clocks have independent rising edges.
module cd40110(clk_up, clk_down, reset, inhibit, latch_en, carry, borrow, seg);
    input clk_up, clk_down, reset, inhibit, latch_en;
    output reg carry, borrow;
    output reg [6:0] seg;
    reg [3:0] count, digit;
    reg prev_up, prev_down;

    // Typical 5 V output pulse widths in ns. Propagation delays are omitted.
    parameter T_CARRY = 230, T_BORROW = 275;

    always @(clk_up or clk_down or reset)
    begin
        if (reset) begin
            count <= 4'd0;
            carry <= 1'b1;
            borrow <= 1'b1;
        end
        else if (!inhibit) begin
            if (clk_up && !prev_up) begin
                if (count == 9) begin
                    count <= 4'd0;
                    carry <= 1'b0;
                    carry <= #T_CARRY 1'b1;
                end
                else
                    count <= count + 1'b1;
            end
            else if (clk_down && !prev_down) begin
                if (count == 0) begin
                    count <= 4'd9;
                    borrow <= 1'b0;
                    borrow <= #T_BORROW 1'b1;
                end
                else
                    count <= count - 1'b1;
            end
        end
        prev_up = clk_up;
        prev_down = clk_down;
    end

    // A high latch input freezes the display only.
    always @(*)
        if (!latch_en)
            digit = count;

    // Common-cathode display. seg[6:0] = {a,b,c,d,e,f,g}.
    always @(*)
    begin
        case (digit)
            4'd0: seg = 7'b1111110;
            4'd1: seg = 7'b0110000;
            4'd2: seg = 7'b1101101;
            4'd3: seg = 7'b1111001;
            4'd4: seg = 7'b0110011;
            4'd5: seg = 7'b1011011;
            4'd6: seg = 7'b1011111;
            4'd7: seg = 7'b1110000;
            4'd8: seg = 7'b1111111;
            4'd9: seg = 7'b1111011;
            default: seg = 7'b0000000;
        endcase
    end
endmodule
