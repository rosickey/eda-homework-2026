module top_tb;
    wire clk;
    reg CPU, CPD, CR, TE, LE;
    wire [6:0] seg;
    wire CO;
    integer i;
    clk_gen u_clk_gen (clk);
    cd40110 u_cd40110 (CPU, CPD, CR, TE, LE, seg, CO);
    initial begin
        i = 0;
        CPU = 1'b0;
        CPD = 1'b0;
        TE = 1'b0;
        LE = 1'b0;
        CR = 1'b1;
        #5 CR = 1'b0;
        for(i=0;i<12;i=i+1)
        begin
            @(negedge clk);
            CPU = 1'b1;
            @(negedge clk);
            CPU = 1'b0;
        end
        for(i=0;i<3;i=i+1)
        begin
            @(negedge clk);
            CPD = 1'b1;
            @(negedge clk);
            CPD = 1'b0;
        end
        @(negedge clk);
        CR = 1'b1;
        @(negedge clk);
        CR = 1'b0;
        $finish;
    end
    initial begin
        $dumpfile("done.vcd");
        $dumpvars;
        #1500 $finish;
    end
endmodule
