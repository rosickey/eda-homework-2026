module cd40110(up,down,reset,carry_out,borrow_out,q);
    input up,down,reset;
    output reg [3:0] q;
    output reg carry_out,borrow_out;
    always@(*)
    begin
        if(reset)
        begin
            q = 4'd0;
            carry_out = 1'b1;
            borrow_out = 1'b1;
        end
        else if(up && !down)
        begin
            if(q == 4'd9)
            begin
                q = 4'd0;
                carry_out = 1'b0;
            end
            else
            begin
                q = q + 1'b1;
                carry_out = 1'b1;
            end
            borrow_out = 1'b1;
        end
        else if(down && !up)
        begin
            if(q == 4'd0)
            begin
                q = 4'd9;
                borrow_out = 1'b0;
            end
            else
            begin
                q = q - 1'b1;
                borrow_out = 1'b1;
            end
            carry_out = 1'b1;
        end
        else
        begin
            q = q;
            carry_out = 1'b1;
            borrow_out = 1'b1;
        end
    end
endmodule