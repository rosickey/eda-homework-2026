module DE1_Soc (
    input CLOCK_50,
    input [9:0] SW,
    input [3:0] KEY,
    output [9:0] LEDR,
    output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5
);

reg [3:0] din;
wire a,b,c,d,e,f,g;
cd4511 u_cd4511(din[0],din[1],din[2],din[3],a,b,c,d,e,f,g);

always@(*)
begin
    case(SW[2:0])
        3'b000:din=4'b0000;
        3'b001:din=4'b0010;
        3'b010:din=4'b0100;
        3'b011:din=4'b1000;
        default:din=4'b0000;
    endcase
end

assign HEX0_N = ~{g,f,e,d,c,b,a};
assign HEX1_N = 7'b1111111;
assign HEX2_N = 7'b1111111;
assign HEX3_N = 7'b1111111;
assign HEX4_N = 7'b1111111;
assign HEX5_N = 7'b1111111;
assign LEDR = SW;

endmodule
