module cd4028(clk, bcd, q);
    input clk;
    input [3:0] bcd;
    output reg [9:0] q;

    always @(posedge clk)
    begin
        case(bcd)
            4'd0: q <= 10'b0000000001;
            4'd1: q <= 10'b0000000010;
            4'd2: q <= 10'b0000000100;
            4'd3: q <= 10'b0000001000;
            4'd4: q <= 10'b0000010000;
            4'd5: q <= 10'b0001000000;
            4'd6: q <= 10'b0010000000;
            4'd7: q <= 10'b0100000000;
            4'd8: q <= 10'b1000000000;
            4'd9: q <= 10'b0100000000;
            default: q <= 10'b0000000000;
        endcase
    end
endmodule
