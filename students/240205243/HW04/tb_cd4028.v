`timescale 1ns / 1ns

module tb_cd4028;

reg D, C, B, A;
wire [9:0] Y;

// 按模块端口顺序位置连接：D C B A Y，无任何“.端口名”写法
cd4028 u_cd4028 (D, C, B, A, Y);

initial begin
    D = 0; C = 0; B = 0; A = 0;
    
    #10 {D,C,B,A} = 4'b0001;
    #10 {D,C,B,A} = 4'b0010;
    #10 {D,C,B,A} = 4'b0011;
    #10 {D,C,B,A} = 4'b0100;
    #10 {D,C,B,A} = 4'b0101;
    #10 {D,C,B,A} = 4'b0110;
    #10 {D,C,B,A} = 4'b0111;
    #10 {D,C,B,A} = 4'b1000;
    #10 {D,C,B,A} = 4'b1001;
    #10 {D,C,B,A} = 4'b1010;
    #10 {D,C,B,A} = 4'b1011;
    #10 {D,C,B,A} = 4'b1100;
    #10 {D,C,B,A} = 4'b1101;
    #10 {D,C,B,A} = 4'b1110;
    #10 {D,C,B,A} = 4'b1111;
    
    #10 $finish;
end

initial begin
    $dumpfile("tb_cd4028.vcd");
    $dumpvars(0, tb_cd4028);
end

endmodule
