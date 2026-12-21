module cd40110_tb;

wire        clk;
wire        a, b, c, d, e, f, g;
wire        carry;
wire        borrow;

reg         reset;
reg         toggle_en;
reg         latch_en;
reg         clk_up;
reg         clk_down;

clk_gen u_clk_gen (clk);

cd40110 u_cd40110 (
    clk_up,
    clk_down,
    reset,
    toggle_en,
    latch_en,
    a,
    b,
    c,
    d,
    e,
    f,
    g,
    carry,
    borrow
);

always @(posedge clk) begin
    clk_up <= ~clk_up;
end

initial begin
    clk_down = 1'b0;
    clk_up   = 1'b0;
end

initial begin
    reset     = 1'b1;
    toggle_en = 1'b0;
    latch_en  = 1'b0;

    #5  reset     = 1'b0;
    #190 toggle_en = 1'b1;
    #120 toggle_en = 1'b0;
    #40  toggle_en = 1'b1;
    #40  toggle_en = 1'b0;
    #60  latch_en  = 1'b1;
    #80  latch_en  = 1'b0;
    #20  reset     = 1'b1;
    #20  reset     = 1'b0;
    #65  $finish;
end

initial begin
    $dumpfile("cd40110_tb.vcd");
    $dumpvars;
end

endmodule
