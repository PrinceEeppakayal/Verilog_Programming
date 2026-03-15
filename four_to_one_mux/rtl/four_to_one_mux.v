`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 22:14:50
// Design Name: 
// Module Name: four_to_one_mux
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


module four_to_one_mux(
input a,
input b,
input c,
input d,
input [1:0] select,
output reg dout
);

always @(a,b,c,d,select[1:0])
case(select)
    2'b00 : dout = a;
    2'b01 : dout = b;
    2'b10 : dout = c;
    2'b11 : dout = d;
endcase

endmodule
