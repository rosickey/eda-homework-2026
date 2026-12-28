module cd4017(clk, reset, inhibit, carry_out, q);
    input clk, reset, inhibit;
    output carry_out;
    output [9:0] q;
    reg [3:0] cnt = 4'd0;

    always @(posedge clk or posedge reset) begin
        if (reset)
            cnt <= 4'd0;
        else if (!inhibit) begin
            if (cnt == 4'd9)
                cnt <= 4'd0;
            else
                cnt <= cnt + 4'd1;
        end
    end

    assign q = 10'b0000_0000_01 << cnt;
    assign carry_out = (cnt == 4'd9) ? 1'b1 : 1'b0;
endmodule
