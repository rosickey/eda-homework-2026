module cd4028(A, B, C, D, en, reset,
               Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8, Q9);
    input A, B, C, D, en, reset;
    output Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8, Q9;
    reg [9:0] q;

    assign {Q9, Q8, Q7, Q6, Q5, Q4, Q3, Q2, Q1, Q0} = (en && !reset) ? q : 10'b0;

    always @(*)
    begin
        case ({D, C, B, A})
            4'd0: q = 10'b0000000001;
            4'd1: q = 10'b0000000010;
            4'd2: q = 10'b0000000100;
            4'd3: q = 10'b0000001000;
            4'd4: q = 10'b0000010000;
            4'd5: q = 10'b0000100000;
            4'd6: q = 10'b0001000000;
            4'd7: q = 10'b0010000000;
            4'd8: q = 10'b0100000000;
            4'd9: q = 10'b1000000000;
            default: q = 10'b0000000000;
        endcase
    end
endmodule
