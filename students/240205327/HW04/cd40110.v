`timescale 1ns/1ns
module cd40110(clk,latch,reset,carry,borrow,seg);
    input clk,latch,reset;
    output carry,borrow;
    output reg [6:0] seg;
    reg [3:0] count;
    reg [3:0] disp;

    always@(posedge clk or posedge reset)
    begin
        if(reset)
            count<=0;
        else if(count==9)
            count<=0;
        else
            count<=count+1;
    end

    assign carry=(count!=9);
    assign borrow=(count!=0);

    always@(*)
    begin
        if(reset)
            disp=0;
        else if(latch)
            disp=count;
    end

    always@(*)
    begin
        case(disp)
            4'd0:seg=7'b0111111;
            4'd1:seg=7'b0000110;
            4'd2:seg=7'b1011011;
            4'd3:seg=7'b1001111;
            4'd4:seg=7'b1100110;
            4'd5:seg=7'b1101101;
            4'd6:seg=7'b1111101;
            4'd7:seg=7'b0000111;
            4'd8:seg=7'b1111111;
            4'd9:seg=7'b1101111;
            default:seg=7'b0000000;
        endcase
    end
endmodule
