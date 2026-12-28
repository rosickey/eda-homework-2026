module cd40110 (clk_up, clk_down, reset, le, te, carry, borrow, seg);
    input clk_up;
    input clk_down;
    input reset;
    input le;
    input te;
    output carry;
    output borrow;
    output [6:0] seg;

    reg carry;
    reg borrow;
    reg [6:0] seg;
    reg [3:0] count;
    reg [3:0] display;

    initial begin
        count = 4'd0;
        display = 4'd0;
        carry = 1'b1;
        borrow = 1'b1;
        seg = 7'b1111110;
    end

    always @(posedge clk_up or posedge clk_down or posedge reset or posedge te) begin
        if (reset) begin
            count <= 4'd0;
            carry <= 1'b1;
            borrow <= 1'b1;
        end
        else if (!te) begin
            if (clk_up && !clk_down) begin
                if (count == 4'd9) begin
                    count <= 4'd0;
                    carry <= 1'b0;
                end
                else begin
                    count <= count + 1'b1;
                    carry <= 1'b1;
                end
                borrow <= 1'b1;
            end
            else if (clk_down && !clk_up) begin
                if (count == 4'd0) begin
                    count <= 4'd9;
                    borrow <= 1'b0;
                end
                else begin
                    count <= count - 1'b1;
                    borrow <= 1'b1;
                end
                carry <= 1'b1;
            end
        end
        else begin
            carry <= 1'b1;
            borrow <= 1'b1;
        end
    end

    always @(le or count) begin
        if (!le)
            display = count;
    end

    always @(display) begin
        case (display)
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