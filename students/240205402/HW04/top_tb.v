`timescale 1ns/1ns
module top_tb;
wire clk;
wire co, tens_co;
wire [6:0] seg_ones, seg_tens;

clk_gen clk_gen1(clk);
cd40110 ones_place(
    .cpu(clk),
    .cpd(1'b0),
    .te(1'b0),
    .le(1'b0),
    .cr(1'b0),
    .co(co),
    .bo(),
    .seg(seg_ones)
);
cd40110 tens_place(
    .cpu(co),
    .cpd(1'b0),
    .te(1'b0),
    .le(1'b0),
    .cr(1'b0),
    .co(tens_co),
    .bo(),
    .seg(seg_tens)
);

initial begin
    $dumpfile("cd40110_done.vcd");
    $dumpvars;
    #30000 $finish;
end
endmodule