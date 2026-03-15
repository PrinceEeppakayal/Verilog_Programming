`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.02.2026 09:33:37
// Design Name: 
// Module Name: blinking_led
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


module blinking_led(
    input clk,          // 100 MHz inbuilt clock
    input rst,          // Reset input
    output reg led
);

reg [25:0] counter;    // Enough bits for 100 MHz division

always @(posedge clk or posedge rst)
begin
    if (rst)
    begin
        counter <= 0;
        led <= 0;
    end
    else
    begin
        counter <= counter + 1;

        if(counter == 50000000)   // ~0.5 sec delay
        begin
            led <= ~led;
            counter <= 0;
        end
    end
end

endmodule
