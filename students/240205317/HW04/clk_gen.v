/*module clk_gen(clk);
reg clk;
output clk;
initial
begin
clk=0;
forever #10 clk=~clk;
end
endmodule*/ 
`timescale 1s/1ms
module clk_gen(clk);
output clk;
reg clk;
initial
begin
    clk = 0;
    forever #0.5 clk = ~clk;
end
endmodule
