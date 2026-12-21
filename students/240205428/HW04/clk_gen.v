// clk_gen.v Verilog-1995
module clk_gen(
    clk_out
);
output reg clk_out;

initial
begin
    clk_out = 1'b0;
end

always
begin
    #10 clk_out = ~clk_out;
end

endmodule
