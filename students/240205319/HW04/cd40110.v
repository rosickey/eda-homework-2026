module cd40110(up,down,res,le,te,seg,co,bo);
	input up,down,res,le,te;
	output reg [6:0] seg;
	output reg co=1'b1;
    	output reg bo=1'b1;
reg [3:0] count=4'd0;
reg [3:0] display=4'd0;
always @(posedge up or posedge down or posedge res)
begin
   	if (res)
	count <= 4'd0;
	else if(!te)
begin
    	if (up)
begin
        if (count == 4'd9)
            count <= 4'd0;
        else
            count <= count + 1'd1;
    	end
else if (down) 
begin
        if (count == 4'd0)
            count <= 4'd9;
        else
            count <= count - 1'd1;
	end
    end
end
always @(up or posedge res) 
begin
    if (res || !up)
            co <= 1'b1;
        else if (!te && count == 4'd9)
            co <= 1'b0;
    end
always @(down or posedge res) 
begin
    if (res || !down)
            bo <= 1'b1;
        else if (!te && count == 4'd0)
            bo <= 1'b0;
    end
always @(*)
begin
        if (!le)
            display = count;
        case(display)
            4'd0: seg = 7'b1111110;
            4'd1: seg = 7'b0110000;
            4'd2: seg = 7'b1101101;
            4'd3: seg = 7'b1111001;
            4'd4: seg = 7'b0110011;
            4'd5: seg = 7'b1011011;
            4'd6: seg = 7'b1011111;
            4'd7: seg = 7'b1110000;
            4'd8: seg = 7'b1111111;
            4'd9: seg = 7'b1111011;
            default: seg = 7'b0000000;
        endcase
    end
endmodule