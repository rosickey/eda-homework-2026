module cd40110(
    clk_up,
    clk_down,
    reset,
    toggle_en,
    latch_en,
    a, b, c, d, e, f, g,
    carry,
    borrow
);

input        clk_up;
input        clk_down;
input        reset;
input        toggle_en;
input        latch_en;
output reg   a, b, c, d, e, f, g;
output reg   carry;
output reg   borrow;

reg [3:0] cnt;
reg [3:0] cnt_latch;

always @(posedge clk_up or posedge clk_down or posedge reset) begin
    if(reset) begin
        cnt <= 4'd0;
    end
    else if(toggle_en) begin
        cnt <= cnt;
    end
    else if(clk_up && !clk_down) begin
        if(cnt == 4'd9)
            cnt <= 4'd0;
        else
            cnt <= cnt + 1'b1;
    end
    else if(clk_down && !clk_up) begin
        if(cnt == 4'd0)
            cnt <= 4'd9;
        else
            cnt <= cnt - 1'b1;
    end
end

always @(*) begin
    if(latch_en)
        cnt_latch = cnt_latch;
    else
        cnt_latch = cnt;
end

always @(*) begin
    case(cnt_latch)
        4'd0: {a,b,c,d,e,f,g} = 7'b1111110;
        4'd1: {a,b,c,d,e,f,g} = 7'b0110000;
        4'd2: {a,b,c,d,e,f,g} = 7'b1011011;
        4'd3: {a,b,c,d,e,f,g} = 7'b1111001;
        4'd4: {a,b,c,d,e,f,g} = 7'b0110011;
        4'd5: {a,b,c,d,e,f,g} = 7'b1101011;
        4'd6: {a,b,c,d,e,f,g} = 7'b1101111;
        4'd7: {a,b,c,d,e,f,g} = 7'b1110000;
        4'd8: {a,b,c,d,e,f,g} = 7'b1111111;
        4'd9: {a,b,c,d,e,f,g} = 7'b1111011;
        default: {a,b,c,d,e,f,g} = 7'b0000000;
    endcase
end

always @(*) begin
    carry  = (cnt == 4'd9) ? 1'b0 : 1'b1;
    borrow = (cnt == 4'd0) ? 1'b0 : 1'b1;
end

endmodule

