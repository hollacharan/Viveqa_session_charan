`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/29/2026 03:51:20 PM
// Design Name: 
// Module Name: jk_ff_tb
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


module jk_ff_tb( );
reg j,k,clk,rst;
wire q,qb;
jk_ff uut(.clk(clk),.rst(rst),.j(j),.k(k),.q(q),.qb(qb));
initial 
clk=1'b0;
always #5 clk=~clk;

initial begin
rst=1'b1;#10;
rst=1'b0;#10;
j=1'b0;k=1'b0;#10;
j=1'b0;k=1'b1;#10;
j=1'b1;k=1'b0;#10;
j=1'b1;k=1'b1;#10;
$finish;
end

initial
$monitor(" j=%b k=%b clk=%b rst=%b q=%b qb=%b",j,k,clk,rst,q,qb);


endmodule
