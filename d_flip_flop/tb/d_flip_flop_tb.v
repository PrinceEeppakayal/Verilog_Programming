`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 20:42:22
// Design Name: 
// Module Name: d_flip_flop_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module d_flip_flop_tb();
reg clk;
reg reset;
reg en;
reg din;
wire dout;

d_flip_flop tb(clk,reset,en,din,dout);

initial begin
clk = 0;
reset = 0;
en = 0;
din = 0;
#100;
reset = 1;
end

always #5 clk = ~clk;
always #17 en = ~en;
always #23 din = ~din;

endmodule
