module clk_gen (
    input  wire clk_in,
    output reg  clk_out
);
    reg [25:0] cnt;
    always @(posedge clk_in) begin
        cnt <= cnt + 1'b1;
        clk_out <= cnt[20]; // 仿真用cnt[20]变化更快
    end
endmodule
