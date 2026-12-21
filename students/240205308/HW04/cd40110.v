module cd40110(
    input clk,    
    input rst_n,    
    input up_down, 
    output reg [3:0] q
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) q <= 4'd0;
        else if (up_down) q <= (q == 4'd9) ? 4'd0 : q + 1'b1;
        else              q <= (q == 4'd0) ? 4'd9 : q - 1'b1;
    end
endmodule