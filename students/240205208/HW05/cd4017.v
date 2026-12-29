module cd4017(clk, reset, q);
input clk;
input reset;
output reg [9:0] q;
reg [3:0] cnt;
always @(posedge clk) begin
    if(reset) begin
        cnt <= 4'd0;
        q   <= 10'b0000000001;
    end
    else begin
        if(cnt < 4'd8)
            cnt <= cnt + 1'b1;
        else
            cnt <= 4'd0;
        case(cnt)
            4'd0: q <= 10'b0000000001;
            4'd1: q <= 10'b0000000010;
            4'd2: q <= 10'b0000000100;
            4'd3: q <= 10'b0000001000;
            4'd4: q <= 10'b0000010000;
            4'd5: q <= 10'b0000100000;
            4'd6: q <= 10'b0001000000;
            4'd7: q <= 10'b0010000000;
            4'd8: q <= 10'b0100000000;
            default: q <= 10'b0000000001;
        endcase
    end
end
endmodule
