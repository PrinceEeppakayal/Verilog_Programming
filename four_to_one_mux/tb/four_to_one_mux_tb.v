`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.10.2024 22:19:12
// Design Name: 
// Module Name: four_to_one_mux_tb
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


module four_to_one_mux_tb();
reg a,b,c,d;
reg [1:0] select;
wire dout;

four_to_one_mux tb(a,b,c,d,select,dout);
initial begin
a = 1'b0;
b = 1'b0;
c = 1'b0;
d = 1'b0;
select = 1'b0;
#100;
end

always #5 a = ~a;
always #15 b = ~b;
always #40 c = ~c;
always #60 d = ~d;
always #90 select = select+1;

endmodule
