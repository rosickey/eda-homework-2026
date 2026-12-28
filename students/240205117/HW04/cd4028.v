module cd4028(a,b,c,d,reset,inhibit,q);
	input a,b,c,d,reset,inhibit;
	output [9:0] q;
	wire [3:0] code;
	assign code={d,c,b,a};
	assign q=(~reset&~inhibit&(code<10))?(10'b0000_0000_01<<code):10'b0;
endmodule