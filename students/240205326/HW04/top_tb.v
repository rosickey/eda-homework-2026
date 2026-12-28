module top_tb;
    wire clk;
    wire [1:0] clk_up;
    wire [1:0] clk_down;
    wire [1:0] carry_out;
    wire [1:0] borrow_out;
    wire [6:0] seg [0:1];

    reg reset;
    reg toggle_enable_n;
    reg latch_enable;

    clk_gen u_clk(clk);

    cd40110 u_40110_0(
        .clk_up(clk_up[0]),
        .clk_down(clk_down[0]),
        .reset(reset),
        .toggle_enable_n(toggle_enable_n),
        .latch_enable(latch_enable),
        .carry_out(carry_out[0]),
        .borrow_out(borrow_out[0]),
        .seg(seg[0])
    );

    cd40110 u_40110_1(
        .clk_up(clk_up[1]),
        .clk_down(clk_down[1]),
        .reset(reset),
        .toggle_enable_n(toggle_enable_n),
        .latch_enable(latch_enable),
        .carry_out(carry_out[1]),
        .borrow_out(borrow_out[1]),
        .seg(seg[1])
    );

    assign clk_up[0] = clk;
    assign clk_down[0] = 1'b0;
    assign clk_up[1] = carry_out[0];
    assign clk_down[1] = borrow_out[0];

    initial
    begin
        $dumpfile("cd40110.vcd");
        $dumpvars(0, top_tb);

        reset = 1'b1;
        toggle_enable_n = 1'b0;
        latch_enable = 1'b0;

        #15 reset = 1'b0;

        #2016;
        if ((seg[1] == 7'b1111110) &&
            (seg[0] == 7'b0110000))
            $display("PASS: two-digit cascade display = 01");
        else
            $display("ERROR: tens seg=%b, units seg=%b",
                     seg[1], seg[0]);

        $finish;
    end
endmodule