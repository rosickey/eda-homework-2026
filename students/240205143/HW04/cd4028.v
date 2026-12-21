`timescale 1ns/1ps
// CD4028：BCD-to-decimal decoder，4位BCD输入译码为10路one-hot输出
// 控制端：reset 高电平复位（输出全0）；inhibit 高电平禁止译码（输出全0）
module cd4028(reset, inhibit, bcd, y);
    input reset;
    input inhibit;
    input [3:0] bcd;
    output [9:0] y;
    reg [9:0] y;
    always @(*) begin
        if (reset || inhibit)
            y = 10'b00_0000_0000;
        else begin
            case (bcd)
                4'd0: y = 10'b00_0000_0001;
                4'd1: y = 10'b00_0000_0010;
                4'd2: y = 10'b00_0000_0100;
                4'd3: y = 10'b00_0000_1000;
                4'd4: y = 10'b00_0001_0000;
                4'd5: y = 10'b00_0010_0000;
                4'd6: y = 10'b00_0100_0000;
                4'd7: y = 10'b00_1000_0000;
                4'd8: y = 10'b01_0000_0000;
                4'd9: y = 10'b10_0000_0000;
                default: y = 10'b00_0000_0000;
            endcase
        end
    end
endmodule
