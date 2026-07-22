`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 04:32:15 PM
// Design Name: 
// Module Name: four_bit_adder_tb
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


module four_bit_adder_tb();
reg [3:0]a,b;
reg c_in;
wire [3:0]sum;
wire carry;
four_bit_adder uut(a,b,sum,carry);
integer i,j,k;
initial begin
for(k=0;k<2;k=k+1)begin
for(i=0;i<16;i=i+1)begin
for(j=0;j<16;j=j+1)begin
c_in=k;
a=i;
b=j;
#10;
end
end
end
$finish;
end
initial begin
$monitor("sum of a=%d & b_in=%d with mode=%b is %d and carry is %d",a,b,c_in,sum,carry);
end




endmodule
