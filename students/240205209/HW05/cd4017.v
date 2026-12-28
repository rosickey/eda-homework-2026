module cd4017(clk,q);
    input clk;
    output [7:0] q ;
    reg[3:0] count = 0;   
    always@( posedge clk )
        begin
            if(count == 7)
                count <= 0;
            else
                count <= count + 1;
        end
    assign q = 8'b0000_0001<<count;
endmodule
