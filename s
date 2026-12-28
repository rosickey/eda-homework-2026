[1mdiff --git a/students/248205501/HW04/cd40110.v b/students/248205501/HW04/cd40110.v[m
[1mnew file mode 100644[m
[1mindex 0000000..e07c895[m
[1m--- /dev/null[m
[1m+++ b/students/248205501/HW04/cd40110.v[m
[36m@@ -0,0 +1,70 @@[m
[32m+[m[32mmodule cd40110 (CLK_UP, CLK_DOWN, RESET, LE, TE, CARRY, BORROW, SEG);[m
[32m+[m[32m    input CLK_UP;[m
[32m+[m[32m    input CLK_DOWN;[m
[32m+[m[32m    input RESET;[m
[32m+[m[32m    input LE;[m
[32m+[m[32m    input TE;[m
[32m+[m[32m    output reg CARRY = 1'b1;[m
[32m+[m[32m    output reg BORROW = 1'b1;[m
[32m+[m[32m    output reg [6:0] SEG;[m
[32m+[m[32m    reg [3:0] count = 4'd0;[m
[32m+[m[32m    reg [3:0] display = 4'd0;[m
[32m+[m
[32m+[m[32m    always @(posedge CLK_UP or posedge CLK_DOWN or posedge RESET)[m
[32m+[m[32m    begin[m
[32m+[m[32m        if (RESET)[m
[32m+[m[32m            count <= 4'd0;[m
[32m+[m[32m        else if (!TE)[m
[32m+[m[32m        begin[m
[32m+[m[32m            if (CLK_UP)[m
[32m+[m[32m            begin[m
[32m+[m[32m                if (count == 4'd9)[m
[32m+[m[32m                    count <= 4'd0;[m
[32m+[m[32m                else[m
[32m+[m[32m                    count <= count + 1'b1;[m
[32m+[m[32m            end[m
[32m+[m[32m            else if (CLK_DOWN)[m
[32m+[m[32m            begin[m
[32m+[m[32m                if (count == 4'd0)[m
[32m+[m[32m                    count <= 4'd9;[m
[32m+[m[32m                else[m
[32m+[m[32m                    count <= count - 1'b1;[m
[32m+[m[32m            end[m
[32m+[m[32m        end[m
[32m+[m[32m    end[m
[32m+[m
[32m+[m[32m    always @(CLK_UP or posedge RESET)[m
[32m+[m[32m    begin[m
[32m+[m[32m        if (RESET || !CLK_UP)[m
[32m+[m[32m            CARRY <= 1'b1;[m
[32m+[m[32m        else if (!TE && count == 4'd9)[m
[32m+[m[32m            CARRY <= 1'b0;[m
[32m+[m[32m    end[m
[32m+[m
[32m+[m[32m    always @(CLK_DOWN or posedge RESET)[m
[32m+[m[32m    begin[m
[32m+[m[32m        if (RESET || !CLK_DOWN)[m
[32m+[m[32m            BORROW <= 1'b1;[m
[32m+[m[32m        else if (!TE && count == 4'd0)[m
[32m+[m[32m            BORROW <= 1'b0;[m
[32m+[m[32m    end[m
[32m+[m
[32m+[m[32m    always @(*)[m
[32m+[m[32m    begin[m
[32m+[m[32m        if (!LE)[m
[32m+[m[32m            display = count;[m
[32m+[m[32m        case (display)[m
[32m+[m[32m            4'd0: SEG = 7'b1111110;[m
[32m+[m[32m            4'd1: SEG = 7'b0110000;[m
[32m+[m[32m            4'd2: SEG = 7'b1101101;[m
[32m+[m[32m            4'd3: SEG = 7'b1111001;[m
[32m+[m[32m            4'd4: SEG = 7'b0110011;[m
[32m+[m[32m            4'd5: SEG = 7'b1011011;[m
[32m+[m[32m            4'd6: SEG = 7'b1011111;[m
[32m+[m[32m            4'd7: SEG = 7'b1110000;[m
[32m+[m[32m            4'd8: SEG = 7'b1111111;[m
[32m+[m[32m            4'd9: SEG = 7'b1111011;[m
[32m+[m[32m            default: SEG = 7'b0000000;[m
[32m+[m[32m        endcase[m
[32m+[m[32m    end[m
[32m+[m[32mendmodule[m
\ No newline at end of file[m
[1mdiff --git a/students/248205501/HW04/clk_gen.v b/students/248205501/HW04/clk_gen.v[m
[1mnew file mode 100644[m
[1mindex 0000000..6796b77[m
[1m--- /dev/null[m
[1m+++ b/students/248205501/HW04/clk_gen.v[m
[36m@@ -0,0 +1,8 @@[m
[32m+[m[32mmodule clk_gen(clk);[m
[32m+[m	[32moutput  reg clk;[m
[32m+[m	[32minitial[m[41m [m
[32m+[m	[32mbegin[m
[32m+[m		[32mclk=0;[m
[32m+[m		[32mforever #10 clk=~clk;[m
[32m+[m	[32mend[m
[32m+[m[32mendmodule[m
\ No newline at end of file[m
[1mdiff --git a/students/248205501/HW04/report.png b/students/248205501/HW04/report.png[m
[1mnew file mode 100644[m
[1mindex 0000000..30b0cbb[m
Binary files /dev/null and b/students/248205501/HW04/report.png differ
[1mdiff --git a/students/248205501/HW04/top_tb.v b/students/248205501/HW04/top_tb.v[m
[1mnew file mode 100644[m
[1mindex 0000000..7d04e6b[m
[1m--- /dev/null[m
[1m+++ b/students/248205501/HW04/top_tb.v[m
[36m@@ -0,0 +1,39 @@[m
[32m+[m[32mmodule top_tb;[m
[32m+[m[32m    wire CLK_UP;[m
[32m+[m[32m    reg CLK_DOWN;[m
[32m+[m[32m    reg RESET;[m
[32m+[m[32m    reg LE;[m
[32m+[m[32m    reg TE;[m
[32m+[m[32m    wire CARRY;[m
[32m+[m[32m    wire BORROW;[m
[32m+[m[32m    wire [6:0] SEG;[m
[32m+[m
[32m+[m[32m    clk_gen u_clk_gen(CLK_UP);[m
[32m+[m[32m    cd40110 u_cd40110(CLK_UP, CLK_DOWN, RESET, LE, TE, CARRY, BORROW, SEG);[m
[32m+[m
[32m+[m[32m    initial[m
[32m+[m[32m    begin[m
[32m+[m[32m        $dumpfile("cd40110.vcd");[m
[32m+[m[32m        $dumpvars();[m
[32m+[m[32m        CLK_DOWN = 1'b0;[m
[32m+[m[32m        RESET = 1'b1;[m
[32m+[m[32m        LE = 1'b0;[m
[32m+[m[32m        TE = 1'b0;[m
[32m+[m[32m        #5 RESET = 1'b0;[m
[32m+[m[32m        #2 CLK_DOWN = 1'b1;[m
[32m+[m[32m        #2 CLK_DOWN = 1'b0;[m
[32m+[m[32m        #12 CLK_DOWN = 1'b1;[m
[32m+[m[32m        #1 CLK_DOWN = 1'b0;[m
[32m+[m[32m        #1 CLK_DOWN = 1'b1;[m
[32m+[m[32m        #1 CLK_DOWN = 1'b0;[m
[32m+[m[32m        #1 CLK_DOWN = 1'b1;[m
[32m+[m[32m        #1 CLK_DOWN = 1'b0;[m
[32m+[m[32m        #1 CLK_DOWN = 1'b1;[m
[32m+[m[32m        #1 CLK_DOWN = 1'b0;[m
[32m+[m[32m        #37 LE = 1'b1;[m
[32m+[m[32m        #30 LE = 1'b0;[m
[32m+[m[32m        #20 TE = 1'b1;[m
[32m+[m[32m        #30 TE = 1'b0;[m
[32m+[m[32m        #300 $finish;[m
[32m+[m[32m    end[m
[32m+[m[32mendmodule[m
\ No newline at end of file[m
