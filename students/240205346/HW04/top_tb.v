module top_tb;
    reg clk_up, clk_dn, reset, te, le;
    wire ones_cout, ones_borrow;
    wire tens_cout, tens_borrow;
    wire [6:0] ones_seg, tens_seg;

    cd40110 ones_place(clk_up, clk_dn, reset, te, le, ones_cout, ones_borrow, ones_seg);
    cd40110 tens_place(ones_cout, ones_borrow, reset, te, le, tens_cout, tens_borrow, tens_seg);

    initial begin
        $dumpfile("done");
        $dumpvars();

        clk_up=0; clk_dn=0; reset=1; te=0; le=0;
        #200 reset=0;

        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        te=1;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        te=0;
        le=1;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_up=1;
        #100 clk_up=0;
        le=0;
        #100 clk_up=1;
        #100 clk_up=0;
        #100 clk_dn=1;
        #100 clk_dn=0;
        #100 clk_dn=1;
        #100 clk_dn=0;
        #100 clk_dn=1;
        #100 clk_dn=0;
        #100 clk_dn=1;
        #100 clk_dn=0;
        #100 clk_dn=1;
        #100 clk_dn=0;
        #100 clk_dn=1;
        #100 clk_dn=0;
        #100 clk_dn=1;
        #100 clk_dn=0;

        #200 $finish;
    end
endmodule
