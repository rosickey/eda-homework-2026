module cd4028(din, y);
input  [3:0] din;
output reg [9:0] y;

always @(*) begin
    y = 10'b0000000000;
    if(din <= 4'd9) begin
        y[din] = 1'b1;
    end
end

endmodule
