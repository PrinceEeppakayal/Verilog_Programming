`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 19:28:49
// Design Name: 
// Module Name: one_bit_full_adder_tb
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


module one_bit_full_adder_tb();
reg a,b,cin;
wire sum,carry;

one_bit_full_adder tb(a,b,cin,sum,carry);

initial begin 
a = 1'b0;
b = 1'b0;
cin = 1'b0;
#100;
end

always #5 a = ~a;
always #10 b = ~b;
always #20 cin = ~cin;
endmodule
