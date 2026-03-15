`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.02.2026 09:01:44
// Design Name: 
// Module Name: interfacing_sensor_tb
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


module interfacing_sensor_tb();

    reg clk;
    reg rst;
    reg ir_in;
    wire led;

    interfacing_sensor uut (
        .clk(clk),
        .rst(rst),
        .ir_in(ir_in),
        .led(led)
    );

    // Clock generator
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst = 1;
        ir_in = 1;
        #20;
        rst = 0;

        #100000;
        ir_in = 0;

        #600000;
        ir_in = 1;

        #600000;
        $finish;
    end

endmodule