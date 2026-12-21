module cd40110(CPU, CPD, CR, TE, LE, seg, CO);
    input CPU, CPD, CR, TE, LE;
    output reg [6:0] seg;
    output reg CO;
    reg [3:0] cnt;
    reg [3:0] latch;
    reg CPU_d, CPD_d;
    wire up_edge, down_edge;
    initial
    begin
        CPU_d = 1'b0;
        CPD_d = 1'b0;
    end
    always@(posedge CPU or negedge CPU)
    begin
        CPU_d <= CPU;
    end
    always@(posedge CPD or negedge CPD)
    begin
        CPD_d <= CPD;
    end
    assign up_edge = CPU & ~CPU_d;
    assign down_edge = CPD & ~CPD_d;
    always@(posedge CR or posedge up_edge or posedge down_edge)
    begin
        if(CR)
        begin
            cnt = 4'd0;
            CO = 1'b1;
        end
        else if(up_edge && !TE)
        begin
            CO = 1'b1;
            if(cnt == 4'd9)
            begin
                cnt = 4'd0;
                CO = 1'b0;
            end
            else
            begin
                cnt = cnt + 1'b1;
            end
        end
        else if(down_edge && !TE)
        begin
            CO = 1'b1;
            if(cnt == 4'd0)
            begin
                cnt = 4'd9;
            end
            else
            begin
                cnt = cnt - 1'b1;
            end
        end
    end
    always@(CR or LE or cnt)
    begin
        if(CR)
        begin
            latch = 4'd0;
        end
        else if(!LE)
        begin
            latch = cnt;
        end
    end
    always@(*)
    begin
        case(latch)
            4'b0000: seg = 7'b111_1110;
            4'b0001: seg = 7'b011_0000;
            4'b0010: seg = 7'b110_1101;
            4'b0011: seg = 7'b111_1001;
            4'b0100: seg = 7'b011_0011;
            4'b0101: seg = 7'b101_1011;
            4'b0110: seg = 7'b101_1111;
            4'b0111: seg = 7'b111_0000;
            4'b1000: seg = 7'b111_1111;
            4'b1001: seg = 7'b111_1011;
            default: seg = 7'b000_0000;
        endcase
    end
endmodule
