module DE1_SoC (
    input  wire [2:0] SW,
    output wire [6:0] HEX0_N
);
    reg  [3:0] BCD;
    wire [6:0] SEG;

    always @(*) begin
        if (SW == 3'b000)
            BCD = 4'b0000;
        else if (SW == 3'b001)
            BCD = 4'b0010;
        else if (SW == 3'b010)
            BCD = 4'b0100;
        else if (SW == 3'b100)
            BCD = 4'b1000;
        else
            BCD = 4'b1111;
    end

    cd4511 u_cd4511 (BCD[3], BCD[2], BCD[1], BCD[0], SEG);

    assign HEX0_N[0] = ~SEG[6];
    assign HEX0_N[1] = ~SEG[5];
    assign HEX0_N[2] = ~SEG[4];
    assign HEX0_N[3] = ~SEG[3];
    assign HEX0_N[4] = ~SEG[2];
    assign HEX0_N[5] = ~SEG[1];
    assign HEX0_N[6] = ~SEG[0];
endmodule
