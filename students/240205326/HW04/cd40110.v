module cd40110(clk_up, clk_down, reset, toggle_enable_n, latch_enable,
               carry_out, borrow_out, seg);
    input clk_up;
    input clk_down;
    input reset;
    input toggle_enable_n;
    input latch_enable;
    output reg carry_out;
    output reg borrow_out;
    output [6:0] seg;

    reg [3:0] count;
    reg [3:0] display_count;
    reg clk_up_last;
    reg clk_down_last;

    always @(clk_up or clk_down or posedge reset)
    begin
        if (reset)
        begin
            count <= 4'd0;
            carry_out <= 1'b1;
            borrow_out <= 1'b1;
        end
        else if (!toggle_enable_n)
        begin
            if (clk_up && !clk_up_last)
            begin
                if (count == 4'd9)
                begin
                    count <= 4'd0;
                    carry_out <= 1'b0;
                    carry_out <= #1 1'b1;
                end
                else
                    count <= count + 1'b1;
            end

            if (clk_down && !clk_down_last)
            begin
                if (count == 4'd0)
                begin
                    count <= 4'd9;
                    borrow_out <= 1'b0;
                    borrow_out <= #1 1'b1;
                end
                else
                    count <= count - 1'b1;
            end
        end

        clk_up_last = clk_up;
        clk_down_last = clk_down;
    end

    always @(count or latch_enable or posedge reset)
    begin
        if (reset)
            display_count <= 4'd0;
        else if (!latch_enable)
            display_count <= count;
    end

    function [6:0] decode_7seg;
        input [3:0] value;
        begin
            case (value)
                4'd0: decode_7seg = 7'b1111110;
                4'd1: decode_7seg = 7'b0110000;
                4'd2: decode_7seg = 7'b1101101;
                4'd3: decode_7seg = 7'b1111001;
                4'd4: decode_7seg = 7'b0110011;
                4'd5: decode_7seg = 7'b1011011;
                4'd6: decode_7seg = 7'b1011111;
                4'd7: decode_7seg = 7'b1110000;
                4'd8: decode_7seg = 7'b1111111;
                4'd9: decode_7seg = 7'b1111011;
                default: decode_7seg = 7'b0000000;
            endcase
        end
    endfunction

    assign seg = decode_7seg(display_count);
endmodule