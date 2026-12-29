`timescale 1ns/1ps

module DE1_SoC (
    input  wire [9:0] SW,      
    input  wire [3:0] KEY_N, 
    output wire [9:0] LEDR      
);

    wire clk_1s;                
    wire carry_out;        
    wire [9:0] q;            


    reg por_reset = 1'b0;
    initial begin
        #1 por_reset = 1'b1;   
        #2 por_reset = 1'b0;    
    end


    clk_gen_1s u_clk (
        .clk (clk_1s)
    );


    cd4017 u_cd4017 (
        .clk       (clk_1s),
        .reset     (~KEY_N[0] | por_reset),
        .inhibit   (SW[0]),
        .carry_out (carry_out),
        .q         (q)
    );

    wire [9:0] q_dir = SW[1] ? {q[0], q[1], q[2], q[3], q[4],
                                q[5], q[6], q[7], q[8], q[9]}
                            : q;

    wire [9:0] trail = SW[1] ? (q_dir | {q_dir[8:0], 1'b0})
                             : (q_dir | {1'b0, q_dir[9:1]});

    assign LEDR = SW[2] ? trail : q_dir;

endmodule
