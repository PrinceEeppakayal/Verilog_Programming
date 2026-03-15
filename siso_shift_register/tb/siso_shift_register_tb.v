`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 21:40:21
// Design Name: 
// Module Name: siso_shift_register_tb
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


module siso_shift_register_tb();
reg clk;
reg reset;
reg serial_in;
wire serial_out;

siso_shift_register tb(clk,reset,serial_in,serial_out);
initial begin
clk = 0;
reset = 1;
serial_in = 1;
#100;
reset = 0;
end

always #5 clk = ~clk;
always #20 serial_in = ~serial_in;

endmodule
