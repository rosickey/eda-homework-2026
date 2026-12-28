module cd40110 (clk_up, clk_down, reset, LE, TE, CARRY, BORROW, SEG);
    input clk_up;
    input clk_down;
    input reset;
    input LE;
    input TE;
    output reg CARRY = 1'b1;
    output reg BORROW = 1'b1;
    output reg [6:0] SEG;
    reg [3:0] count = 4'd0;
    reg [3:0] display = 4'd0;

    always @(posedge clk_up or posedge clk_down or posedge reset)
    begin
        if (reset)
            count <= 4'd0;
        else if (!TE)
        begin
            if (clk_up)
            begin
                if (count == 4'd9)
                    count <= 4'd0;
                else
                    count <= count + 1'b1;
            end
            else if (clk_down)
            begin
                if (count == 4'd0)
                    count <= 4'd9;
                else
                    count <= count - 1'b1;
            end
        end
    end

    always @(clk_up or posedge reset)
    begin
        if (reset || !clk_up)
            CARRY <= 1'b1;
        else if (!TE && count == 4'd9)
            CARRY <= 1'b0;
    end

    always @(clk_down or posedge reset)
    begin
        if (reset || !clk_down)
            BORROW <= 1'b1;
        else if (!TE && count == 4'd0)
            BORROW <= 1'b0;
    end

    always @(*)
    begin
        if (!LE)
            display = count;
        case (display)
            4'd0: SEG = 7'b1111110;
            4'd1: SEG = 7'b0110000;
            4'd2: SEG = 7'b1101101;
            4'd3: SEG = 7'b1111001;
            4'd4: SEG = 7'b0110011;
            4'd5: SEG = 7'b1011011;
            4'd6: SEG = 7'b1011111;
            4'd7: SEG = 7'b1110000;
            4'd8: SEG = 7'b1111111;
            4'd9: SEG = 7'b1111011;
            default: SEG = 7'b0000000;
        endcase
    end
endmodule