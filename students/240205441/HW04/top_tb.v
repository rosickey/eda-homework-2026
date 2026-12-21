module test_40110;
    wire clk;
    reg reset, toggle, latch;
    reg up_down_sel;
    wire clk_up, clk_dn;
    wire a, b, c, d, e, f, g;
    wire carry, borrow;
    clk_gen u_clk(clk);
    assign clk_up = up_down_sel ? clk : 1'b0;
    assign clk_dn = up_down_sel ? 1'b0 : clk;
    cd40110 u_40110(clk_up, clk_dn, reset, toggle, latch, a, b, c, d, e, f, g, carry, borrow);
    initial begin
        $dumpfile("done");
        $dumpvars();
    end
    initial begin
        reset=1; toggle=0; latch=0; up_down_sel=1;
        #20 reset = 0;
        #210 toggle = 1;
        #10 up_down_sel = 0;
        #10 toggle = 0;
        #200 $finish();
    end
endmodule
