module test_cd4028;
reg [3:0] din;
wire [9:0] q;

cd4028 u_cd4028(din,q);
initial
begin
    $dumpfile("cd4028.vcd");
    $dumpvars();
    din = 4'd0;
    #10 din = 4'd1;
    #10 din = 4'd2;
    #10 din = 4'd3;
    #10 din = 4'd4;
    #10 din = 4'd5;
    #10 din = 4'd6;
    #10 din = 4'd7;
    #10 din = 4'd8;
    #10 din = 4'd9;
    #10 din = 4'd10;
    #20 $finish();
end
endmodule

