module cd4511 (a, b, c, d, i);
    input a;
    input b;
    input c;
    input d;
    output [6:0] i;
    reg [6:0] i;
    initial begin
        i = 7'b0000000;
    end
    always @(a or b or c or d) begin
        case ({d, c, b, a})
            4'd0: i = 7'b1111110;
            4'd1: i = 7'b0110000;
            4'd2: i = 7'b1101101;
            4'd3: i = 7'b1111001;
            4'd4: i = 7'b0110011;
            4'd5: i = 7'b1011011;
            4'd6: i = 7'b1011111;
            4'd7: i = 7'b1110000;
            4'd8: i = 7'b1111111;
            4'd9: i = 7'b1111011;
            default: i = 7'b0000000;
        endcase
    end
endmodule