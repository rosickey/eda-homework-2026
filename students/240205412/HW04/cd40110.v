module cd40110(clk,clr,te,le,up_down,a,b,c,d,e,f,g);
input clk,clr,te,le,up_down;
output reg a,b,c,d,e,f,g;

reg [3:0] count;
reg [3:0] disp;

always@(posedge clk)
begin
    if(clr)
        count <= 4'b0000;
    else if(te)
        count <= count;
    else if(up_down)
    begin
        if(count == 4'd9)
            count <= 4'b0000;
        else
            count <= count + 1;
    end
    else
    begin
        if(count == 4'd0)
            count <= 4'd9;
        else
            count <= count - 1;
    end
end

always@(*)
begin
    if(le)
        disp = disp;
    else
        disp = count;
end

always@(*)
begin
    case(disp)
        4'd0: {a,b,c,d,e,f,g} = 7'b1111110;
        4'd1: {a,b,c,d,e,f,g} = 7'b0110000;
        4'd2: {a,b,c,d,e,f,g} = 7'b1101101;
        4'd3: {a,b,c,d,e,f,g} = 7'b1111001;
        4'd4: {a,b,c,d,e,f,g} = 7'b0110011;
        4'd5: {a,b,c,d,e,f,g} = 7'b1011011;
        4'd6: {a,b,c,d,e,f,g} = 7'b1011111;
        4'd7: {a,b,c,d,e,f,g} = 7'b1110000;
        4'd8: {a,b,c,d,e,f,g} = 7'b1111111;
        4'd9: {a,b,c,d,e,f,g} = 7'b1111011;
        default: {a,b,c,d,e,f,g} = 7'b0000000;
    endcase
end

endmodule
