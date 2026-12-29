module clk_gen(clk);
output clk;
reg clk;
initial begin
    clk = 0;
    forever #5000000 clk = ~clk;
end
endmodule
