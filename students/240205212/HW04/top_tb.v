`timescale 1ns/1ps
module top_tb;
    reg clk;
    reg [3:0] data;
    wire [9:0] y;

    // CD4082 dual four-input AND: ten decoders, five IC packages.
    // y[i] is asserted only for data == i; y[0] is unused (0).
    cd4082 u1 (.a(~data[0]), .b(~data[1]), .c(~data[2]), .d(data[3]),  .y(y[1]));
    cd4082 u2 (.a(~data[0]), .b(~data[1]), .c(data[2]),  .d(~data[3]), .y(y[2]));
    cd4082 u3 (.a(~data[0]), .b(~data[1]), .c(data[2]),  .d(data[3]),  .y(y[3]));
    cd4082 u4 (.a(~data[0]), .b(data[1]),  .c(~data[2]), .d(~data[3]), .y(y[4]));
    cd4082 u5 (.a(~data[0]), .b(data[1]),  .c(~data[2]), .d(data[3]),  .y(y[5]));
    cd4082 u6 (.a(~data[0]), .b(data[1]),  .c(data[2]),  .d(~data[3]), .y(y[6]));
    cd4082 u7 (.a(~data[0]), .b(data[1]),  .c(data[2]),  .d(data[3]),  .y(y[7]));
    cd4082 u8 (.a(data[0]),  .b(~data[1]), .c(~data[2]), .d(~data[3]), .y(y[8]));
    cd4082 u9 (.a(data[0]),  .b(~data[1]), .c(~data[2]), .d(data[3]),  .y(y[9]));

    assign y[0] = 1'b0;

    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        data = 4'd0;
        repeat (10) begin
            #100;
            data = data + 1'b1;
        end
        #100;
        $finish;
    end
endmodule
