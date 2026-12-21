module test_cd4028;
    wire clk;
    wire [9:0] q;
    wire carry_out;
    wire [9:0] y;
    reg reset;
    reg inhibit;

    reg [3:0] bcd;
    integer i;

    clk_gen u_clk(clk);
    cd4017 u_4017(clk, reset, inhibit, carry_out, q);
    cd4028 u_4028(bcd, y);

        always @(*) begin
        bcd = 4'd0;
        for(i = 0; i <= 9; i = i + 1) begin
            if(q[i]) begin
                bcd = i[3:0];
            end
        end
    end

    initial begin
        reset = 1'b1;
        inhibit = 1'b0;
        #20 reset = 1'b0;
        #250 $finish;
    end

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars;
    end
endmodule
