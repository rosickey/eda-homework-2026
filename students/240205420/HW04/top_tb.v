module top_tb;
     wire clk;
     reg clr;
     reg up_down;
     wire [3:0] q;
     integer errors;
     integer i;
     integer expected;
     clk_gen u_clk(clk);
     cd40110 u_cd40110(clk, clr, up_down, q);

     initial
     begin
          $dumpfile("done");
          $dumpvars();
          errors = 0;
          clr = 1;
          up_down = 1;
          #25 clr = 0;
          if(q !== 4'b0000)
          begin
               $display("CD40110 RESET ERROR q=%b", q);
               errors = errors + 1;
          end

          expected = 0;
          for(i = 0; i < 12; i = i + 1)
          begin
               @(posedge clk);
               #1;
               if(expected == 9)
                    expected = 0;
               else
                    expected = expected + 1;
               if(q !== expected)
               begin
                    $display("CD40110 UP ERROR q=%b expected=%b", q, expected);
                    errors = errors + 1;
               end
          end
          up_down = 0;
          expected = 2;
          for(i = 0; i < 12; i = i + 1)
          begin
               @(posedge clk);
               #1;
               if(expected == 0)
                    expected = 9;
               else
                    expected = expected - 1;
               if(q !== expected)
               begin
                    $display("CD40110 DOWN ERROR q=%b expected=%b", q, expected);
                    errors = errors + 1;
               end
          end
          clr = 1;
          @(posedge clk);
          #1;
          if(q !== 4'b0000)
          begin
               $display("CD40110 CLEAR ERROR q=%b", q);
               errors = errors + 1;
          end
          $display("CD40110 test errors=%0d", errors);
	  $dumpfile("done");
	  $dumpvars();
          $finish;
     end
endmodule
