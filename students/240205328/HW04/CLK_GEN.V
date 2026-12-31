//=====================================================================
//  CLKGEN.V  --  带使能的时钟发生器（Verilog-1995 风格）
//---------------------------------------------------------------------
//  HALF : 半周期，默认 10（配合 timescale 1ns 即 20ns 一个周期）
//  EN   : 时钟使能，EN=1 输出时钟，EN=0 时钟停低电平
//  例化（1995 写法）：
//      CLKGEN UCG (.CLK(CLKUP), .EN(EN_UP));
//      defparam UCG.HALF = 10;
//=====================================================================

`timescale 1ns/1ps

module CLKGEN (CLK, EN);

parameter HALF = 10;

input  EN;
output CLK;

reg    OSC;

assign CLK = EN & OSC;

initial
begin
	OSC = 1'b0;
	forever #(HALF) OSC = ~OSC;
end

endmodule
