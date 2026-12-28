module cd40110(
    input  wire        CPU,
    input  wire        CPD,
    input  wire        LE,
    input  wire        CT,
    input  wire        CR,
    output reg  [6:0]  seg,
    output wire        CO,
    output wire        BO
);

    reg [3:0] cnt;
    reg [3:0] latch;

    always @(posedge CPU or posedge CPD or posedge CR) begin
        if (CR) begin
            cnt <= 4'd0;
        end else if (CT) begin
            cnt <= cnt;
        end else if (CPU) begin
            if (cnt == 4'd9) cnt <= 4'd0;
            else             cnt <= cnt + 4'd1;
        end else if (CPD) begin
            if (cnt == 4'd0) cnt <= 4'd9;
            else             cnt <= cnt - 4'd1;
        end
    end

    always @(cnt or LE) begin
        if (!LE) latch = cnt;
    end

    always @(*) begin
        case (latch)
            4'd0: seg = 7'b1111110;
            4'd1: seg = 7'b0110000;
            4'd2: seg = 7'b1101101;
            4'd3: seg = 7'b1111001;
            4'd4: seg = 7'b0110011;
            4'd5: seg = 7'b1011011;
            4'd6: seg = 7'b1011111;
            4'd7: seg = 7'b1110000;
            4'd8: seg = 7'b1111111;
            4'd9: seg = 7'b1111011;
            default: seg = 7'b0000000;
        endcase
    end

    assign CO = (cnt == 4'd9) ? 1'b0 : 1'b1;
    assign BO = (cnt == 4'd0) ? 1'b0 : 1'b1;

endmodule
