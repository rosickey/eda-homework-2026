`timescale 1ns/1ps

module cd4028(A, B, C, D, en, reset, Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8, Q9);
    input A, B, C, D, en, reset;
    output Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8, Q9;
    reg [9:0] q;

    assign {Q9, Q8, Q7, Q6, Q5, Q4, Q3, Q2, Q1, Q0} = (en && !reset) ? q : 10'b0;
    always @(*)
    begin
        case ({D, C, B, A})
            4'd0: q = 10'b00_0000_0001;
            4'd1: q = 10'b00_0000_0010;
            4'd2: q = 10'b00_0000_0100;
            4'd3: q = 10'b00_0000_1000;
            4'd4: q = 10'b00_0001_0000;
            4'd5: q = 10'b00_0010_0000;
            4'd6: q = 10'b00_0100_0000;
            4'd7: q = 10'b00_1000_0000;
            4'd8: q = 10'b01_0000_0000;
            4'd9: q = 10'b10_0000_0000;
            default: q = 10'b00_0000_0000;
        endcase
    end
endmodule
