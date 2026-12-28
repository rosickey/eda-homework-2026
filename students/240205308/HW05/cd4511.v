module cd4511(A0,A1,A2,A3,a,b,c,d,e,f,g);
    input A3,A2,A1,A0;
    output reg a,b,c,d,e,f,g;
    always @(*) case({A3,A2,A1,A0})
        4'b0000: {a,b,c,d,e,f,g} = 7'b111_1110;
        4'b0010: {a,b,c,d,e,f,g} = 7'b110_1101;
        4'b0100: {a,b,c,d,e,f,g} = 7'b011_0011;
        4'b1000: {a,b,c,d,e,f,g} = 7'b111_1111;
        default: {a,b,c,d,e,f,g} = 7'b000_0000;
    endcase
endmodule