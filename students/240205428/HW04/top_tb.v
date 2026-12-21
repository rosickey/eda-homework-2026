// tb_cd40110.v Verilog-1995
module tb_cd40110;

wire clk;
reg CPu_sel;
reg CPd_sel;
reg R;
reg CT;
reg LE;
wire CO;
wire BO;
wire a,b,c,d,e,f,g;

clk_gen u_clk(
    clk
);

cd40110 u_dut(
    CPu_sel ? clk : 1'b0,
    CPd_sel ? clk : 1'b0,
    R,
    CT,
    LE,
    CO,
    BO,
    a,b,c,d,e,f,g
);

initial
begin
    $dumpfile("cd40110.vcd");
    $dumpvars;

    CPu_sel = 1'b0;
    CPd_sel = 1'b0;
    R = 1'b1;
    CT = 1'b0;
    LE = 1'b0;
    #20 R = 1'b0;

    // 加计数
    CPu_sel = 1'b1;
    #200;
    CPu_sel = 1'b0;

    // 减计数
    CPd_sel = 1'b1;
    #200;
    CPd_sel = 1'b0;

    $finish;
end

endmodule
