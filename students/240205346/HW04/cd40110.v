module cd40110 (clk_up, clk_dn, reset, te, le, cout, borrow, seg);
    input clk_up, clk_dn, reset, te, le;
    output cout, borrow;
    output [6:0] seg;
    reg [3:0] count = 0;
    reg [3:0] nxt = 0;
    reg [6:0] seg = 7'b1111110;
    reg co = 0;
    reg bo = 0;

always@(posedge clk_up or posedge clk_dn or posedge reset)
    begin
        if(reset)
            begin
                count<=0;
                seg<=7'b1111110;
                co<=0;
                bo<=0;
            end
        else if(!te)
            begin
                co<=0;
                bo<=0;
                if(clk_up)
                    begin
                        if(count==9)
                            begin
                                nxt=0;
                                co<=1;
                            end
                        else
                            nxt=count+1;
                    end
                else
                    begin
                        if(count==0)
                            begin
                                nxt=9;
                                bo<=1;
                            end
                        else
                            nxt=count-1;
                    end

                count<=nxt;

                if(!le)
                    begin
                        if(nxt==0)      seg<=7'b1111110;
                        else if(nxt==1) seg<=7'b0110000;
                        else if(nxt==2) seg<=7'b1101101;
                        else if(nxt==3) seg<=7'b1111001;
                        else if(nxt==4) seg<=7'b0110011;
                        else if(nxt==5) seg<=7'b1011011;
                        else if(nxt==6) seg<=7'b1011111;
                        else if(nxt==7) seg<=7'b1110000;
                        else if(nxt==8) seg<=7'b1111111;
                        else            seg<=7'b1111011;
                    end
            end
    end

assign cout = co;
assign borrow = bo;
endmodule