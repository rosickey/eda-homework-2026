module cd40110(clk, clr, up_down, q);
input clk, clr, up_down;
output reg [3:0] q;
always @(posedge clk or posedge clr) 
begin
    if (clr)
        q <= 4'd0;
    else if (up_down) begin
        if (q == 4'd9)
            q <= 4'd0;
        else
            q <= q + 4'd1;
    end else begin
        if (q == 4'd0)
            q <= 4'd9;
        else
            q <= q - 4'd1;
    end
end
endmodule
