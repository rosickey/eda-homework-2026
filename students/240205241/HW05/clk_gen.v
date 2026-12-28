module clk_gen(clk);
    output reg clk;
    reg [25:0] cnt;
    initial begin
        clk = 1'b0;
        cnt = 26'd0;
    end
    always begin
        #0.5;
        cnt = cnt + 1'b1;
        if (cnt == 26'd500) begin
            clk = ~clk;
            cnt = 26'd0;
        end
    end
endmodule
