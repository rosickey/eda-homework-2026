module cd4511(a,b,c,d,le,bi,lt,seg);
	input a;
	input b;
	input c;
	input d;
	input le;
	input bi;
	input lt;
	output reg [6:0] seg;

	// BCD 译码 + LT 灯测试 + BI 消隐 + LE 锁存
	// 4511 芯片内部自带锁存器，LE 为高时保持显示，故此处使用电平敏感锁存
	always@(*)
	begin
		if(lt==1'b0)
			seg=7'b1111111;
		else if(bi==1'b0)
			seg=7'b0000000;
		else if(le==1'b1)
			seg=seg;
		else
		begin
			case({d,c,b,a})
				4'd0: seg=7'b0111111;
				4'd1: seg=7'b0000110;
				4'd2: seg=7'b1011011;
				4'd3: seg=7'b1001111;
				4'd4: seg=7'b1100110;
				4'd5: seg=7'b1101101;
				4'd6: seg=7'b1111101;
				4'd7: seg=7'b0000111;
				4'd8: seg=7'b1111111;
				4'd9: seg=7'b1101111;
				default: seg=7'b0000000;
			endcase
		end
	end
endmodule
