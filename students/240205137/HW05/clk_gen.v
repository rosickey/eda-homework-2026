module clk_gen_1s(clk_in, clk);
    input clk_in;
    output reg clk;
    reg [7:0] cnt;

    initial begin
        cnt = 8'd0;
        clk = 1'b0;
    end

    always @(posedge clk_in) begin
        if (cnt == 8'd249) begin
            cnt <= 8'd0;
            clk <= ~clk;
        end else begin
            cnt <= cnt + 8'd1;
        end
    end
endmodule
