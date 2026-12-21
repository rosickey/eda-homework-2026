`timescale 1ns/1ps

module cd4028(A, B, C, D, en, Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8, Q9);
    input A, B, C, D, en;
    output Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8, Q9;
    reg [9:0] q;

    assign {Q9, Q8, Q7, Q6, Q5, Q4, Q3, Q2, Q1, Q0} = en ? q : 10'b0;
    always @(*)
    begin
        case ({D, C, B, A})
            4'b0000: q = 10'b00_0000_0001;
            4'b0001: q = 10'b00_0000_0010;
            4'b0010: q = 10'b00_0000_0100;
            4'b0011: q = 10'b00_0000_1000;
            4'b0100: q = 10'b00_0001_0000;
            4'b0101: q = 10'b00_0010_0000;
            4'b0110: q = 10'b00_0100_0000;
            4'b0111: q = 10'b00_1000_0000;
            4'b1000: q = 10'b01_0000_0000;
            4'b1001: q = 10'b10_0000_0000;
            default: q = 10'b00_0000_0000;
        endcase
    end
endmodule
