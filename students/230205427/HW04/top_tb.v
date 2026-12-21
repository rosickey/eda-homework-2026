module top_tb;
    wire clk;
    reg up,down,reset;
    wire [3:0] q;
    wire carry_out,borrow_out;
    integer i;
    clk_gen u_clk_gen (clk);
    cd40110 u_cd40110 (up,down,reset,carry_out,borrow_out,q);
    initial begin
        reset = 1'b1;
        up = 1'b0;
        down = 1'b0;
        #5 reset = 1'b0;
        for(i=0;i<10;i=i+1)
        begin
            @(negedge clk);
            up = 1'b1;
            down = 1'b0;
            @(negedge clk);
            up = 1'b0;
        end
        for(i=0;i<10;i=i+1)
        begin
            @(negedge clk);
            up = 1'b0;
            down = 1'b1;
            @(negedge clk);
            down = 1'b0;
        end
        @(negedge clk);
        reset = 1'b1;
        @(negedge clk);
        reset = 1'b0;
        $finish;
    end
    initial begin
        $dumpfile("done.vcd");
        $dumpvars;
        #1500 $finish;
    end
endmodule