`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/03/2026 11:08:33 AM
// Design Name: 
// Module Name: dff_glitch_tb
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


module dff_glitch_tb(  );
reg clk,rst,d;
wire q,qb;
dff_glitch uut(clk,rst,d,q,qb);
initial
clk=1'b0;
always #5 clk=~clk;
initial begin
rst=1'b1;#10;
rst=1'b0;
d=1'b0;#10;d=1'b1;#10;d=1'b0;#15;
$finish;
end
initial begin
$monitor("clk=%b rst=%b d=%b q=%b qb=%b",clk,rst,d,q,qb );
end

endmodule
