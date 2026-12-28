module cd4511(A0,A1,A2,A3,a,b,c,d,e,f,g);
input A0,A1,A2,A3;
output reg a,b,c,d,e,f,g;
reg [3:0] count;
reg [6:0] lock;
always@(A0 or A1 or A2 or A3)
begin
count={A3,A2,A1,A0};
case(count)
4'b0000 : lock = 7'b1111110;
4'b0001 : lock=7'b0110000;
4'b0010 : lock=7'b1101101;
4'b0011 : lock=7'b1001111;
4'b0100 : lock=7'b0110011;
4'b0101 : lock=7'b1011011;
4'b0110 : lock=7'b0011111;
4'b0111 : lock=7'b1110000;
4'b1000 : lock=7'b1111111;
default : lock=7'b0000000;
endcase
{a,b,c,d,e,f,g} =lock;

end
endmodule








