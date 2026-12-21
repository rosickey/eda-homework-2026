module top_tb;
              reg clr,te,le,up_down;
              wire clk,a,b,c,d,e,f,g,co,bo;
              clk_gen u_clk(clk);
              cd40110 u_40110(clk,clr,up_down,te,le,co,bo,a,b,c,d,e,f,g);
              initial begin
                         $dumpfile("done");
                         $dumpvars;
                         clr=1;
                         te=0;
                         le=0;
                         up_down=1;
                         #20 clr=0;
                         #200;
                         #20 le=1;
                         #100 le=0;
                         up_down=0;
                         #200;
                         le=1;
                         #80;
                         te=0;
                         clr=1;
                         #20 clr=0;
                         #100 $finish;
              end
endmodule