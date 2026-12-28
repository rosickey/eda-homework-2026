module cd4028(din,q);
input [3:0] din;
output [9:0] q;
reg [9:0] q_r;

always@(*)
begin
    case(din)
        4'd0: q_r = 10'b0000000001;
        4'd1: q_r = 10'b0000000010;
        4'd2: q_r = 10'b0000000100;
        4'd3: q_r = 10'b0000001000;
        4'd4: q_r = 10'b0000010000;
        4'd5: q_r = 10'b0000100000;
        4'd6: q_r = 10'b0001000000;
        4'd7: q_r = 10'b0010000000;
        4'd8: q_r = 10'b0100000000;
        4'd9: q_r = 10'b1000000000;
        default: q_r = 10'b0000000000;
    endcase
end
assign q = q_r;
endmodule



