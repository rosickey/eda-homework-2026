 `timescale 1ns/1ps

module top_tb;
    reg  [3:0] bcd;
    wire [9:0] Y;
    wire clk;

    // 时钟生成模块
    clk_gen u_clk_gen(
        .clk(clk)
    );

    // CD4028：组合逻辑，没有 clk 端口
    cd4028 u_cd4028(
        .D(bcd[3]),
        .C(bcd[2]),
        .B(bcd[1]),
        .A(bcd[0]),
        .Y(Y)
    );

    initial begin
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);

        bcd = 4'd0;

        repeat (16) begin
            @(posedge clk);  // 等时钟上升沿
            #2;              // 等组合逻辑稳定
            $display("time=%0t  BCD=%b (%0d)  Y=%b  clk=%b",
                     $time, bcd, bcd, Y, clk);
            bcd = bcd + 1'b1;
        end

        #20 $finish;
    end

endmodule

