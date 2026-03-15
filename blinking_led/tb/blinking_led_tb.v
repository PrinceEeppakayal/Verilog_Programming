`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.02.2026 09:34:11
// Design Name: 
// Module Name: blinking_led_tb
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


module blinking_led_tb();
reg clk;
reg rst;
wire led;

// DUT instantiation (match module name exactly)
led_blink uut (
    .clk(clk),
    .rst(rst),
    .led(led)
);

// 100 MHz clock generation (10ns period)
always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;

    #20 rst = 0;   // Release reset after 20ns

    #1000000;      // Simulation run time
    $stop;
end

endmodule
