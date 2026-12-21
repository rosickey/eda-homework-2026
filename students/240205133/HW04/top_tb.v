module top_tb;

wire clk;
reg [3:0] cnt;
wire [9:0] Y;

clk_gen u_clk (clk);

always @(posedge clk)
begin
    if (cnt == 4'd9)
        cnt <= 4'd0;
    else
        cnt <= cnt + 4'd1;
end

cd4028 u_dec (cnt[3], cnt[2], cnt[1], cnt[0], Y);

initial
begin
    cnt = 4'd0;
    $dumpfile("cd4028.vcd");
    $dumpvars(0, top_tb);
    #200;
    $finish;
end

endmodule
