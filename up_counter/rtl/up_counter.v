`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 21:13:20
// Design Name: 
// Module Name: up_counter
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


module up_counter(
input clk,
input reset,
input updown,
output reg [3:0] count
);

always @(posedge clk or posedge reset)
begin
if(reset)
    count <= 4'b0;
else if(updown)
    count <= count+1;
end

endmodule
