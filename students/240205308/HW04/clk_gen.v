module clk_gen #(parameter N = 2)(
    input clk, rst_n,
    output reg tick
);
    reg [3:0] cnt;
    always @(posedge clk or negedge rst_n)
        if (!rst_n) begin cnt <= 0; tick <= 0; end
        else if (cnt == N-1) begin cnt <= 0; tick <= 1; end
        else begin cnt <= cnt + 1'b1; tick <= 0; end
endmodule