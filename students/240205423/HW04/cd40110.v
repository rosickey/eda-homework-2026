module cd40110(R, CPu, CPd, TE, LE, CO, BO, a, b, c, d, e, f, g);
	input R;
	input CPu;
	input CPd;
	input TE;
	input LE;
	output CO;
	output BO;
	output a;
	output b;
	output c;
	output d;
	output e;
	output f;
	output g;
	reg [3:0] cnt;
	reg [3:0] latch_dat;
	reg a,b,c,d,e,f,g;
	reg CO, BO;
	task seg_dec;
	input [3:0] din;
	begin
    		case(din)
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
endtask

always @(posedge CPu or posedge CPd or posedge R)
begin
    if (R)
        cnt <= 4'd0;
    else if (TE == 1'b0)
    begin
        if (CPu)
        begin
            if (cnt == 4'd9)
                cnt <= 4'd0;
            else
                cnt <= cnt + 4'd1;
        end
        else if (CPd)
        begin
            if (cnt == 4'd0)
                cnt <= 4'd9;
            else
                cnt <= cnt - 4'd1;
        end
    end
end

always @(cnt)
	begin
	    CO = (cnt == 4'd9) ? 1'b0 : 1'b1;
	    BO = (cnt == 4'd0) ? 1'b0 : 1'b1;
	end

always @(LE or cnt or latch_dat)
	begin
  	  if (LE)
        	seg_dec(latch_dat);
    	else
    		begin
        		seg_dec(cnt);
        		latch_dat = cnt;
    	end
	end
endmodule
