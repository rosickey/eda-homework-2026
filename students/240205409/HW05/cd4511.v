module cd4511(A0,A1,A2,A3,a,b,c,d,e,f,g);
	input A0,A1,A2,A3;
	output a,b,c,d,e,f,g;
	always@(A0 or A1 or A2 or A3)
	begin
		case({A0,A1,A2,A3})
		4'0000:{a,b,c,d,e,f,g}<=7'b111_1100;
		4'0001:{a,b,c,d,e,f,g}<=7'b011_0000;
		4'0010:{a,b,c,d,e,f,g}<=7'b110_1101;
		4'0011:{a,b,c,d,e,f,g}<=7'b111_1001;
		4'0100:{a,b,c,d,e,f,g}<=7'b011_0011;
		4'0101:{a,b,c,d,e,f,g}<=7'b101_1011;
		4'0110:{a,b,c,d,e,f,g}<=7'b101_1111;
		4'0111:{a,b,c,d,e,f,g}<=7'b111_0000;
		4'1000:{a,b,c,d,e,f,g}<=7'b111_1111;
		4'1001:{a,b,c,d,e,f,g}<=7'b111_1011;
		default:{a,b,c,d,e,f,g}<=7'bx;
	endcase			
	end
endmondule