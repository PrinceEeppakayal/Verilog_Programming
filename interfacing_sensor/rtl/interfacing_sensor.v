`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.02.2026 08:52:41
// Design Name: 
// Module Name: interfacing_sensor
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


module interfacing_sensor(
    input clk,
    input rst,
    input ir_in,
    output reg led
);

    reg [15:0] counter;
    reg stable_state;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 0;
            stable_state <= 1;
        end else begin
            if (ir_in == stable_state) begin
                counter <= 0;
            end else begin
                counter <= counter + 1;
                if (counter == 16'd50000) begin
                    stable_state <= ir_in;
                    counter <= 0;
                end
            end
        end
    end

    always @(posedge clk or posedge rst) begin
        if (rst)
            led <= 0;
        else if (stable_state == 0)
            led <= 1;
        else
            led <= 0;
    end

endmodule
