`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/30/2026 09:08:49 AM
// Design Name: 
// Module Name: modes_tb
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


module modes_tb();
reg a,b,clk,rst;
reg[1:0]mode;
wire q,qb;
modes_ff uut(a,b,clk,rst,mode,q,qb);
initial clk=1'b0;
always #2 clk=~clk;
initial begin
rst=1'b1;#5rst=1'b0;
a=1'b0;b=1'b0;mode=2'b00;#5;
a=1'b0;b=1'b0;mode=2'b01;#5;
a=1'b0;b=1'b0;mode=2'b10;#5;

a=1'b0;b=1'b1;mode=2'b00;#5;
a=1'b0;b=1'b1;mode=2'b01;#5;
a=1'b0;b=1'b1;mode=2'b10;#5;

a=1'b1;b=1'b0;mode=2'b00;#5;
a=1'b1;b=1'b0;mode=2'b01;#5;
a=1'b1;b=1'b0;mode=2'b10;#5;

a=1'b1;b=1'b1;mode=2'b00;#5;
a=1'b1;b=1'b1;mode=2'b01;#5;
a=1'b1;b=1'b1;mode=2'b10;#5;

$finish;
end
initial
$monitor("a=%b b=%b clk=%b rst=%b mode=%b q=%b qb=%b ",a,b,clk,rst,mode,q,qb);



endmodule
