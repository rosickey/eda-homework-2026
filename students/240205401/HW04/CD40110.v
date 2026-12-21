module cd40110(clk,clr,ld,up_down,d,q,cout,tens_cout);

input clk;
input clr;
input ld;
input up_down;
input [3:0] d;

output reg [3:0] q;
output reg cout;
output reg tens_cout;

always @(posedge clk or posedge clr) begin
	if (clr) begin
		q <= 4'd0;
        cout <= 1'b1;
        tens_cout <= 1'b1;
    end else if (ld) begin
        q <= d;
        cout <= 1'b1;
        tens_cout <= 1'b1;
    end else if (up_down) begin
        if (q == 4'd9) begin
            q <= 4'd0;
            cout <= 1'b0;
        end else begin
            q <= q + 4'd1;
            cout <= 1'b1;
        end
        tens_cout <= 1'b1;
    end else begin
        if (q == 4'd0) begin
            q <= 4'd9;
            tens_cout <= 1'b0;
        end else begin
            q <= q - 4'd1;
            tens_cout <= 1'b1;
        end
        cout <= 1'b1;
    end
end

endmodule
