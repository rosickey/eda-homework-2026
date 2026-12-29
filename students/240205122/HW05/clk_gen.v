`timescale 1ms/1ms

module clk_gen(clk);
    output clk;
    reg clk;

    initial begin
        clk = 0;
        forever #50 clk = ~clk;
    end
endmodule
