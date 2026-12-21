`timescale 1ns/1ns

module tb_cd40110;

    reg  CPU;
    reg  CPD;
    reg  LE;
    reg  CT;
    reg  CR;
    wire [6:0] seg;
    wire CO, BO;

    cd40110 uut(
        .CPU(CPU), .CPD(CPD), .LE(LE), .CT(CT), .CR(CR),
        .seg(seg), .CO(CO), .BO(BO)
    );

    initial begin
        $dumpfile("cd40110.vcd");
        $dumpvars(0, tb_cd40110);

        CPU = 0; CPD = 0; LE = 0; CT = 0; CR = 1;
        #50 CR = 0;

        repeat (12) begin
            #50 CPU = 1; #50 CPU = 0;
            #10;
            $display("t=%0t  cnt=%0d  seg=%b  CO=%b BO=%b",
                      $time, uut.cnt, seg, CO, BO);
        end

        LE = 1;
        repeat (3) begin
            #50 CPU = 1; #50 CPU = 0;
            #10;
            $display("t=%0t  cnt=%0d  latch=%0d  seg=%b  CO=%b BO=%b",
                      $time, uut.cnt, uut.latch, seg, CO, BO);
        end
        LE = 0;

        repeat (12) begin
            #50 CPD = 1; #50 CPD = 0;
            #10;
            $display("t=%0t  cnt=%0d  seg=%b  CO=%b BO=%b",
                      $time, uut.cnt, seg, CO, BO);
        end

        #50 CR = 1; #50 CR = 0;
        $display("t=%0t  cnt=%0d  seg=%b  CO=%b BO=%b",
                  $time, uut.cnt, seg, CO, BO);

        #50 $finish;
    end

endmodule
