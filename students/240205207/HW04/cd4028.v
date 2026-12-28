`timescale 1ns/1ps

module cd4028(
    input  D, C, B, A,
    output reg [9:0] Y
);

    // {D,C,B,A}: D=8, C=4, B=2, A=1
    always @(*) begin
        Y = 10'b0;

        case ({D, C, B, A})
            4'd0: Y[0] = 1'b1;
            4'd1: Y[1] = 1'b1;
            4'd2: Y[2] = 1'b1;
            4'd3: Y[3] = 1'b1;
            4'd4: Y[4] = 1'b1;
            4'd5: Y[5] = 1'b1;
            4'd6: Y[6] = 1'b1;
            4'd7: Y[7] = 1'b1;
            4'd8: Y[8] = 1'b1;
            4'd9: Y[9] = 1'b1;
            default: Y = 10'b0;
        endcase
    end

endmodule

