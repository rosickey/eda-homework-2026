module top_tb;
    wire    clk;
    wire [3:0] bcd1;
    wire [3:0] bcd2;
    wire [3:0] bcd3;
    wire [9:0] q1;
    wire [9:0] q2;
    wire [9:0] q3;

    reg [3:0] bcd_reg1;
    reg [3:0] bcd_reg2;
    reg [3:0] bcd_reg3;

    assign bcd1 = bcd_reg1;
    assign bcd2 = bcd_reg2;
    assign bcd3 = bcd_reg3;

    initial
    begin
        bcd_reg1 = 4'd0;
        bcd_reg2 = 4'd0;
        bcd_reg3 = 4'd0;
        #20 bcd_reg1 = 4'd3;
        #40 bcd_reg2 = 4'd5;
        #60 bcd_reg3 = 4'd8;
        #200 $finish;
    end

    clk_gen u_clk_gen(clk);

    cd4028 u1 (clk, bcd1, q1);
    cd4028 u2 (clk, bcd2, q2);
    cd4028 u3 (clk, bcd3, q3);

    initial
    begin
        $dumpfile("top_tb.vcd");
        $dumpvars;
    end
endmodule


