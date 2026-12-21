module top_tb;
    wire clk;
    reg reset;
    reg [3:0] bcd;
    wire [9:0] q;

    clk_gen u_clk_gen (clk);
    cd4028 u_cd4028 (bcd[0], bcd[1], bcd[2], bcd[3], q);

    initial
    begin
        $dumpfile("wave.vcd");
        $dumpvars(0, top_tb);
        bcd = 4'd0;
        reset = 1;
        #25;
        reset = 0;
        #5000;
        $finish;
    end

    always@(posedge clk)
    begin
        if(reset)
            bcd <= 4'd0;
        else
            bcd <= bcd + 1'b1;
    end
endmodule
