module cd4017(clk, mr, q);
input clk;
input mr;
output reg [9:0] q;

always @(posedge clk or posedge mr) begin
    if(mr) begin
        q <= 10'b0000000001;
    end
    else begin
        q <= {q[8:0], q[9]};
    end
end

endmodule
