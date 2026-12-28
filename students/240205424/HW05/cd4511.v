module cd4511(A0,A1,A2,A3,a,b,c,d,e,f,g);
    input A0,A1,A2,A3;
    output a,b,c,d,e,f,g;
    reg a,b,c,d,e,f,g;
    always @(A0 or A1 or A2 or A3) 
    begin
        case({A3,A2,A1,A0}) 
            4'b0000: {a,b,c,d,e,f,g}<=7'b1111110;
            4'b0001: {a,b,c,d,e,f,g}<=7'b0110000;
            4'b0010: {a,b,c,d,e,f,g}<=7'b1101101;
            4'b0011: {a,b,c,d,e,f,g}<=7'b1111001;
            4'b0100: {a,b,c,d,e,f,g}<=7'b0110011;
            4'b0101: {a,b,c,d,e,f,g}<=7'b1011011;
            4'b0110: {a,b,c,d,e,f,g}<=7'b1011111;
            4'b0111: {a,b,c,d,e,f,g}<=7'b1110000;
            4'b1000: {a,b,c,d,e,f,g}<=7'b1111111;
            4'b1001: {a,b,c,d,e,f,g}<=7'b1111011;
            default: {a,b,c,d,e,f,g}<=7'bx;
        endcase
    end
endmodule
