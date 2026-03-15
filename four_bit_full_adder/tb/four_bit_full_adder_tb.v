`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 19:51:23
// Design Name: 
// Module Name: four_bit_full_adder_tb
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


module four_bit_full_adder_tb();
reg [3:0] a;
reg [3:0] b;
reg cin;
wire [3:0] sum;
wire carry;

four_bit_full_adder tb(a,b,cin,sum,carry);

initial begin
a = 4'b0;
b = 4'b0;
cin = 4'b0;
#100;
end

always #5 cin = ~cin;
always #10 a = a+1;
always #100 b = b+1;

endmodule
