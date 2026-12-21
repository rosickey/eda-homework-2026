`timescale 1ns/1ns

module top_tb;
    wire clk;
    reg a;
    reg b;
    reg c;
    reg d;
    reg en;
    reg reset;
    wire [9:0] q;
    integer i;
    integer errors;
    reg [9:0] expected_q;

    clk_gen u_clk_gen (clk);
    cd4028 u_cd4028 (a, b, c, d, en, reset, q);

    task check_output;
        input [9:0] wanted_q;
        begin
            if (q !== wanted_q) begin
                errors = errors + 1;
                $display(
                    "[FAIL] t=%0t BCD=%b%b%b%b q=%b, expected=%b",
                    $time, d, c, b, a, q, wanted_q
                );
            end
        end
    endtask

    initial begin
        errors = 0;
        en = 1'b1;
        reset = 1'b0;
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);

        for (i = 0; i < 16; i = i + 1) begin
            {d, c, b, a} = i;
            @(posedge clk);
            #1;
            if (i < 10)
                expected_q = 10'b0000000001 << i;
            else
                expected_q = 10'b0000000000;
            check_output(expected_q);
        end

        {d, c, b, a} = 4'd3;
        en = 1'b1;
        reset = 1'b0;
        repeat (2) begin
            @(posedge clk);
            #1;
            check_output(10'b0000001000);
        end

        reset = 1'b1;
        repeat (2) begin
            @(posedge clk);
            #1;
            check_output(10'b0000000000);
        end

        reset = 1'b0;
        @(posedge clk);
        #1;
        check_output(10'b0000001000);

        en = 1'b0;
        repeat (2) begin
            @(posedge clk);
            #1;
            check_output(10'b0000000000);
        end

        en = 1'b1;
        @(posedge clk);
        #1;
        check_output(10'b0000001000);

        if (errors == 0)
            $display("--- all CD4028 tests passed ---");
        else
            $display("--- %0d CD4028 test(s) failed ---", errors);

        $finish;
    end
endmodule