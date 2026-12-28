module clk_gen(clk_in, clk_out);
input clk_in;
output reg clk_out;

reg [24:0] cnt;
parameter CNT_MAX = 25'd24999999;

always @(posedge clk_in) begin
    if(cnt == CNT_MAX) begin
        cnt <= 25'd0;
        clk_out <= ~clk_out;
    end
    else begin
        cnt <= cnt + 1'b1;
    end
end

endmodule
