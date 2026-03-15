`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2024 12:24:30
// Design Name: 
// Module Name: all_gates_tb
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


module all_gates_tb();
//input means REG and output means WIRE
reg a;
reg b;
wire and_out, or_out , not_out , nand_out, nor_out, xor_out, xnor_out;

all_gates tb(a,b,and_out, or_out , not_out , nand_out, nor_out, xor_out, xnor_out);

initial begin
a = 1'b1;
b = 1'b0;
end

always #10 a = ~a;
always #5 b = ~b;

endmodule
