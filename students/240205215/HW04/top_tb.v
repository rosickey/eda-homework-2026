module top_tb;
    wire clk;
    reg  D, C, B, A, EN;
    wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7, Y8, Y9;

    clk_gen u_clk_gen(clk);

    cd4028 u_cd4028(
        D, C, B, A, EN,
        Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7, Y8, Y9
    );

    initial begin
        $dumpfile("cd4028.vcd");
        $dumpvars();
        EN = 1'b1;
        {D,C,B,A} = 4'b0000; #10;
        {D,C,B,A} = 4'b0001; #10;
        {D,C,B,A} = 4'b0101; #10;
        EN = 1'b0;
        {D,C,B,A} = 4'b1001; #10;
        EN = 1'b1;
        {D,C,B,A} = 4'b1010; #10;
        #10 $finish;
    end
endmodule
