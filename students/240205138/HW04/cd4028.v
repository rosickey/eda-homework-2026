module cd4028(
    input  D, C, B, A, EN,
    output reg Y0, Y1, Y2, Y3,
    output reg Y4, Y5, Y6, Y7,
    output reg Y8, Y9
);

always @(*) begin
    {Y9,Y8,Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 10'b0000000000;
    if(EN) begin
        case ({D,C,B,A})
            4'b0000: Y0 = 1'b1;
            4'b0001: Y1 = 1'b1;
            4'b0010: Y2 = 1'b1;
            4'b0011: Y3 = 1'b1;
            4'b0100: Y4 = 1'b1;
            4'b0101: Y5 = 1'b1;
            4'b0110: Y6 = 1'b1;
            4'b0111: Y7 = 1'b1;
            4'b1000: Y8 = 1'b1;
            4'b1001: Y9 = 1'b1;
            default: ;
        endcase
    end
end

endmodule
