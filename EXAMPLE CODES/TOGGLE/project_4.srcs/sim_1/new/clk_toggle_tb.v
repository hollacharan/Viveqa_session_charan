`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/26/2026 05:26:37 PM
// Design Name: 
// Module Name: clk_toggle_tb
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


module clk_toggle_tb();
reg clk;
wire q;
clk_toggle uut(clk,q);
initial begin
clk=1'b0;
end
always #5 clk=~clk;
initial
$monitor("clk=%b  q=%b",clk,q);
endmodule
