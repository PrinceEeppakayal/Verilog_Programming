`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 20:57:28
// Design Name: 
// Module Name: d_latch_tb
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


module d_latch_tb();
reg en;
reg reset;
reg din;
wire dout;

d_latch tb(en,reset,din,dout);
initial begin
en = 0;
reset = 0;
din =0;
#100;
reset = 1;
end

always #25 en = ~en;
always #17 din= ~din;

endmodule
