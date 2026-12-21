module cd4028(D,C,B,A,q);
input D,C,B,A;
output [9:0] q;
reg [9:0] q_reg;

always @(*)
begin
    case({D,C,B,A})
        4'b0000: q_reg = 10'b0000000001;
        4'b0001: q_reg = 10'b0000000010;
        4'b0010: q_reg = 10'b0000000100;
        4'b0011: q_reg = 10'b0000001000;
        4'b0100: q_reg = 10'b0000010000;
        4'b0101: q_reg = 10'b0001000000;
        4'b0110: q_reg = 10'b0010000000;
        4'b0111: q_reg = 10'b0100000000;
        4'b1000: q_reg = 10'b1000000000;
        4'b1001: q_reg = 10'b0000000000;
        default: q_reg = 10'b0000000000;
    endcase
end

assign q = q_reg;
endmodule
