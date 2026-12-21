// cd40110.v Verilog-1995, CD40110B
module cd40110(
    CPu,
    CPd,
    R,
    CT,
    LE,
    CO,
    BO,
    a,b,c,d,e,f,g
);
input CPu;
input CPd;
input R;
input CT;
input LE;
output reg CO;
output reg BO;
output reg a,b,c,d,e,f,g;

reg [3:0] cnt;
reg [3:0] latched;

task seg_decode;
input [3:0] din;
begin
    case(din)
    4'd0: {a,b,c,d,e,f,g} = 7'b1111110;
    4'd1: {a,b,c,d,e,f,g} = 7'b0110000;
    4'd2: {a,b,c,d,e,f,g} = 7'b1101101;
    4'd3: {a,b,c,d,e,f,g} = 7'b1111001;
    4'd4: {a,b,c,d,e,f,g} = 7'b0110011;
    4'd5: {a,b,c,d,e,f,g} = 7'b1011011;
    4'd6: {a,b,c,d,e,f,g} = 7'b1011111;
    4'd7: {a,b,c,d,e,f,g} = 7'b1110000;
    4'd8: {a,b,c,d,e,f,g} = 7'b1111111;
    4'd9: {a,b,c,d,e,f,g} = 7'b1111011;
    default: {a,b,c,d,e,f,g} = 7'b0000000;
    endcase
end
endtask

always @(posedge CPu or posedge R)
begin
    if(R) begin
        cnt <= 4'd0;
        CO <= 1'b1;
    end
    else if(CT == 1'b0) begin
        if(cnt == 4'd9) begin
            cnt <= 4'd0;
            CO <= 1'b0;
        end
        else begin
            cnt <= cnt + 4'd1;
            CO <= 1'b1;
        end
    end
end

always @(posedge CPd or posedge R)
begin
    if(R) begin
        cnt <= 4'd0;
        BO <= 1'b1;
    end
    else if(CT == 1'b0) begin
        if(cnt == 4'd0) begin
            cnt <= 4'd9;
            BO <= 1'b0;
        end
        else begin
            cnt <= cnt - 4'd1;
            BO <= 1'b1;
        end
    end
end

always @(cnt or LE)
begin
    if(LE == 1'b1) begin
        seg_decode(latched);
    end
    else begin
        seg_decode(cnt);
        latched <= cnt;
    end
end

endmodule
