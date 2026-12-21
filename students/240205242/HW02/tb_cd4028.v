module tb_cd4028;

reg  [3:0]  din;
wire [9:0]  y;

// 把 y 的每一位单独引出，方便在波形里观察
wire y0 = y[0];
wire y1 = y[1];
wire y2 = y[2];
wire y3 = y[3];
wire y4 = y[4];
wire y5 = y[5];
wire y6 = y[6];
wire y7 = y[7];
wire y8 = y[8];
wire y9 = y[9];

integer i;

cd4028 uut(
    .din(din),
    .y(y)
);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_cd4028);

    $display("din  Y9..Y0      选中输出");
    for (i = 0; i < 16; i = i + 1) begin
        din = i[3:0];
        #10;
        $display("%2d   %b   Y%0d", din, y, (din <= 9) ? din : 0);
    end

    #10 $finish;
end

endmodule