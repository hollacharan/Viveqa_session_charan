`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/18/2026 10:23:29 AM
// Design Name: 
// Module Name: button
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

module button(
    input clk, rst,
    input  [7:0] hex,       // one switch per floor (bit i = floor i button)
    output reg [7:0] req_pulse // one-cycle pulse per new button press
);

reg [7:0] hex_prev;

always @(posedge clk) begin
    if(rst) begin
        hex_prev  <= 8'd0;
        req_pulse <= 8'd0;
    end
    else begin
        req_pulse <= hex & ~hex_prev; // rising-edge detect, per bit
        hex_prev  <= hex;
    end
end

endmodule
