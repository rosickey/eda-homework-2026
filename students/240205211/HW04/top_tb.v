module tb_cd4028;
reg D,C,B,A;
wire [9:0] q;
wire clk;

clk_gen u_clk(clk);
cd4028 uut(D,C,B,A,q);

initial begin
    $dumpfile("wave");
    $dumpvars;
    $monitor("time=%0t, D=%b,C=%b,B=%b,A=%b, q=%b",$time,D,C,B,A,q);
    {D,C,B,A}=4'b0000;#20;
    {D,C,B,A}=4'b0001;#20;
    {D,C,B,A}=4'b0010;#20;
    {D,C,B,A}=4'b0011;#20;
    {D,C,B,A}=4'b0100;#20;
    {D,C,B,A}=4'b0101;#20;
    {D,C,B,A}=4'b0110;#20;
    {D,C,B,A}=4'b0111;#20;
    {D,C,B,A}=4'b1000;#20;
    {D,C,B,A}=4'b1001;#20;
    {D,C,B,A}=4'b1010;#20;
    $finish;
end
endmodule
