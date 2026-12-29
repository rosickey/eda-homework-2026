module cd4017 (
    input  wire       clk,
    input  wire       reset,
    input  wire       inhibit,
    output wire       carry_out,
    output wire [7:0] q
);
    reg [2:0] count = 3'd0;

    always @(posedge clk or posedge reset) begin
        if (reset)
            count <= 3'd0;
        else if (!inhibit)
            count <= (count == 3'd7) ? 3'd0 : (count + 3'd1);
    end

    assign q         = 8'b00000001 << count;
    assign carry_out = (count < 3'd4);
endmodule