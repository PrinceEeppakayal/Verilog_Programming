`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 21:18:00
// Design Name: 
// Module Name: up_counter_tb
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


module up_counter_tb();
reg clk;
reg reset;
reg updown;
wire [3:0] count;

up_counter tb(clk,reset,updown,count);

initial begin
clk = 0;
updown = 0;
reset = 1;
#100;
reset = 0;
end

always #5 clk = ~clk;
always #17 updown = ~updown;

endmodule
