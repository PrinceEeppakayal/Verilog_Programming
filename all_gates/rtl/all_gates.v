`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2024 12:00:40
// Design Name: 
// Module Name: all_gates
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


module all_gates(
input a,
input b,
output and_out, 
output or_out, 
output not_out, 
output nand_out,
output nor_out,
output xor_out,
output xnor_out
);

assign and_out = a&b;
assign or_out = a|b;
assign not_out = ~a;
assign nand_out = ~(a&b);
assign nor_out = ~(a|b);
assign xor_out = a^b;
assign xnor_out = ~(a^b); 
    
endmodule
