// CD40110B - Decade Up/Down Counter + Latch + 7-Segment Driver
// Pin mapping (DIP-16): a=1 b=15 c=14 d=13 e=12 f=3 g=2
//                      toggle=4 reset=5 latch=6 clk_dn=7 clk_up=9
//                      carry=10 borrow=11
module cd40110(clk_up, clk_dn, reset, toggle, latch, a, b, c, d, e, f, g, carry, borrow);
    input clk_up, clk_dn, reset, toggle, latch;
    output a, b, c, d, e, f, g;
    output carry, borrow;
    reg a, b, c, d, e, f, g;
    reg carry, borrow;
    reg[3:0] count;
    reg[3:0] display;
    always@(posedge clk_up or posedge clk_dn or posedge reset)
    begin
        if(reset)
        begin
            count <= 4'b0000;
            display <= 4'b0000;
            carry <= 1'b1;
            borrow <= 1'b1;
        end
        else
        begin
            if(!latch)
                display <= count;
            carry <= 1'b1;
            borrow <= 1'b1;
            if(clk_up && !clk_dn && !toggle)
            begin
                if(count == 9)
                begin
                    count <= 4'b0000;
                    carry <= 1'b0;
                end
                else
                    count <= count + 1;
            end
            else if(clk_dn && !clk_up && !toggle)
            begin
                if(count == 0)
                begin
                    count <= 4'b1001;
                    borrow <= 1'b0;
                end
                else
                    count <= count - 1;
            end
        end
    end
    always@(display)
    begin
        case(display)
            4'b0000:{a,b,c,d,e,f,g}<=7'b111_1110;
            4'b0001:{a,b,c,d,e,f,g}<=7'b011_0000;
            4'b0010:{a,b,c,d,e,f,g}<=7'b110_1101;
            4'b0011:{a,b,c,d,e,f,g}<=7'b111_1001;
            4'b0100:{a,b,c,d,e,f,g}<=7'b011_0011;
            4'b0101:{a,b,c,d,e,f,g}<=7'b101_1011;
            4'b0110:{a,b,c,d,e,f,g}<=7'b101_1111;
            4'b0111:{a,b,c,d,e,f,g}<=7'b111_0000;
            4'b1000:{a,b,c,d,e,f,g}<=7'b111_1111;
            4'b1001:{a,b,c,d,e,f,g}<=7'b111_1011;
            default:{a,b,c,d,e,f,g}<=7'b000_0000;
        endcase
    end
endmodule
