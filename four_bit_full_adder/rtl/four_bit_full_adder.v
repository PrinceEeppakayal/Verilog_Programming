`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 19:42:32
// Design Name: 
// Module Name: four_bit_full_adder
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


module four_bit_full_adder(
input [3:0] a,
input [3:0] b,
input cin,
output [3:0] sum,
output carry
);

wire [2:0] carry_wire;
one_bit_full_adder dut1(a[0],b[0],cin,sum[0],carry_wire[0]);
one_bit_full_adder dut2(a[1],b[1],carry_wire[0],sum[1],carry_wire[1]);
one_bit_full_adder dut3(a[2],b[2],carry_wire[1],sum[2],carry_wire[2]);
one_bit_full_adder dut4(a[3],b[3],carry_wire[2],sum[3],carry);

endmodule
