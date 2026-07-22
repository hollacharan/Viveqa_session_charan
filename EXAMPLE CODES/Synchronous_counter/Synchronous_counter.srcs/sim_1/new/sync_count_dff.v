`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/04/2026 08:27:06 PM
// Design Name: 
// Module Name: sync_count_dff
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


module sync_count_dff();
reg clk,rst;
wire [2:0]q,qb;
sync_counter uut(clk,rst,q,qb);
initial
clk=1'b0;
always #5 clk=~clk;

initial  begin
rst=1'b1;#10;
rst=1'b0;#5000;
$finish;
end
initial
$monitor("clk=%b,rst=%b,q=%b,qb=%b",clk,rst,q,qb);
endmodule
