module DE1_SoC (
    input  wire [2:0] SW,
    output wire [6:0] HEX0_N
);
    reg  [3:0] bcd;
    wire [6:0] seg;

    always @(*) begin
        if (SW == 3'b000)
            bcd = 4'b0000;
        else if (SW == 3'b001)
            bcd = 4'b0010;
        else if (SW == 3'b010)
            bcd = 4'b0100;
        else if (SW == 3'b100)
            bcd = 4'b1000;
        else
            bcd = 4'b1111;
    end

    cd4511 u_cd4511 (bcd[3], bcd[2], bcd[1], bcd[0], seg);

    assign HEX0_N[0] = ~seg[6];
    assign HEX0_N[1] = ~seg[5];
    assign HEX0_N[2] = ~seg[4];
    assign HEX0_N[3] = ~seg[3];
    assign HEX0_N[4] = ~seg[2];
    assign HEX0_N[5] = ~seg[1];
    assign HEX0_N[6] = ~seg[0];
endmodule
