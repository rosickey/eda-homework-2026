`timescale 1ns/1ps

module top_tb;

    reg A,B,C,D;
    wire [9:0] q;
    wire clk;

    integer i;
    integer errors;
    integer checks;

    clk_gen u_clk(clk);
    cd4028 uut(A,B,C,D,q);

    function [9:0] expected_q;
        input [3:0] code;
        begin
            case (code)
                4'd0: expected_q = 10'b0000_0000_01;
                4'd1: expected_q = 10'b0000_0000_10;
                4'd2: expected_q = 10'b0000_0001_00;
                4'd3: expected_q = 10'b0000_0010_00;
                4'd4: expected_q = 10'b0000_0100_00;
                4'd5: expected_q = 10'b0000_1000_00;
                4'd6: expected_q = 10'b0001_0000_00;
                4'd7: expected_q = 10'b0010_0000_00;
                4'd8: expected_q = 10'b0100_0000_00;
                4'd9: expected_q = 10'b1000_0000_00;
                default: expected_q = 10'b0000_0000_00;
            endcase
        end
    endfunction

    task check_code;
        input [3:0] code;
        reg [9:0] exp;
        begin
            {D,C,B,A} = code;
            #1;
            exp = expected_q(code);
            checks = checks + 1;

            if (q !== exp) begin
                errors = errors + 1;
                $display("[%0t] FAIL  DCBA=%b  q=%b  expected=%b",
                         $time, code, q, exp);
            end else begin
                $display("[%0t] PASS  DCBA=%b  q=%b",
                         $time, code, q);
            end
        end
    endtask

    initial begin
        $timeformat(-9, 0, " ns", 8);
        $dumpfile("done.vcd");
        $dumpvars(0, top_tb);

        errors = 0;
        checks = 0;

        check_code(4'd0);

        for (i = 1; i < 16; i = i + 1) begin
            @(negedge clk);
            check_code(i[3:0]);
        end

        @(negedge clk);

        $display("--------------------------------------------------");
        $display("Tests run: %0d, errors: %0d", checks, errors);

        if (errors != 0) begin
            $display("CD4028 TEST FAILED");
            $fatal(1, "CD4028 test failed with %0d error(s)", errors);
        end else begin
            $display("CD4028 TEST PASSED");
            $finish;
        end
    end

endmodule