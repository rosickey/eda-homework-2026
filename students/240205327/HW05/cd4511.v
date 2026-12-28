module cd4511(A0,A1,A2,A3,a,b,c,d,e,f,g);
    input A0,A1,A2,A3;   // A0高位
    output reg a,b,c,d,e,f,g;
    reg [3:0] m;
    reg [6:0] n;

    always@(*)
    begin
        m = {A0, A1, A2, A3};
        case(m)
            4'b0000: n = 7'b1111110;
            4'b0001: n = 7'b0110000;
            4'b0010: n = 7'b1101101;
            4'b0011: n = 7'b1111001;
            4'b0100: n = 7'b0110011;
            4'b0101: n = 7'b1011011;
            4'b0110: n = 7'b1011111;
            4'b0111: n = 7'b1110000;
            4'b1000: n = 7'b1111111;
            4'b1001: n = 7'b1111011;
        endcase
        {a,b,c,d,e,f,g} = n;
    end
endmodule
