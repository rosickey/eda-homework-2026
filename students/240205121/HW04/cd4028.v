module cd4028(a, b, c, d, reset, inhibit, q);
    input        a;
    input        b;
    input        c;
    input        d;
    input        reset;
    input        inhibit;
    output [9:0] q;
    reg    [9:0] q;

    always @(*)
    begin
        if (reset || inhibit)
            q = 10'b0000000000;
        else
        begin
            case ({d, c, b, a})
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
    end
endmodule
