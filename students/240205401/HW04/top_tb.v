module top_tb;

wire clk;
wire cout;
wire tens_cout;
wire [3:0] q;
wire [3:0] tens_q;

reg clr;
reg ld;
reg up_down;
reg [3:0] d;

clk_gen clk_gen1(clk);

cd40110 ones_place(clk,clr,ld,up_down,d,q,cout,tens_cout);

cd40110 tens_place(cout,clr,ld,up_down,d,tens_q,tens_cout_out,tens_borrow_out);

wire tens_cout_out;
wire tens_borrow_out;

initial begin
    clr = 1;
    ld = 0;
    up_down = 1;
    d = 4'd0;

    #20;
    clr = 0;

    #200;
    up_down = 0;

    #200;
    $finish;
end

initial begin
    $dumpfile("done.vcd");
    $dumpvars(0, top_tb);
end

endmodule
