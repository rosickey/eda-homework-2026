module cd4511(a0,a1,a2,a3,a,b,c,d,e,f,g);
input a0,a1,a2,a3;
output a,b,c,d,e,f,g;
reg a,b,c,d,e,f,g;
reg[3:0] bin;
reg[6:0] out;
out={a,b,c,d,e,f,g};
bin={a0,a1,a2,a3};
	always@(a0 or a1 or a2 or a3)
	begin
		case(bin)
		4`h0: out<=7`b1111110;
		4`h1: out<=7`b0000110;
		4`h2: out<=7`b1011011;
		4`h3: out<=7`b1001111;
		4`h4: out<=7`b1100110;
		4`h5: out<=7`b1101101;
		4`h6: out<=7`b1111101;
		4`h7: out<=7`b0000111;
		4`h8: out<=7`b1111111;
		4`h9: out<=7`b1101111;
		default: bin<=7`bx;
		endcase
	end
endmodule