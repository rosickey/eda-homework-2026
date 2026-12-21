module top_tb;
    reg [3:0] bcd;
    reg en, reset;
    wire clk;
    wire [9:0] q;

    clk_gen u_clk(clk);
    cd4028 u_decoder(
        bcd[0], bcd[1], bcd[2], bcd[3], en, reset,
        q[0], q[1], q[2], q[3], q[4],
        q[5], q[6], q[7], q[8], q[9]
    );

    always @(negedge clk)
    begin
        if(bcd < 15)
            bcd <= bcd + 1;
    end

    initial begin
        $dumpfile("done.vcd");
        $dumpvars();
        bcd = 0;
        en = 1;
        reset = 0;
        #90 en = 0;
        #20 en = 1;
        #40 reset = 1;
        #20 reset = 0;
        #200 $finish;
    end
endmodule