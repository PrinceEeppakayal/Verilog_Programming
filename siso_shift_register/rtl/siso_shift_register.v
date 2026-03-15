`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 21:35:24
// Design Name: 
// Module Name: siso_shift_register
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


module siso_shift_register(
input clk,
input reset,
input serial_in,
output reg serial_out
);
parameter width = 4;
reg [width-1:0]shift_reg;

always @(posedge clk or posedge reset)
begin
if(reset)begin
    shift_reg <= 0;
    serial_out <= 0;
end else begin
    shift_reg <= {shift_reg[width-2:0],serial_in};
    serial_out <= shift_reg[width-1];
end
end
    
endmodule
