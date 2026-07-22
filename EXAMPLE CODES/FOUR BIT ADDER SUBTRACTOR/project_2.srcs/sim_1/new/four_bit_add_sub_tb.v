`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 05:14:20 PM
// Design Name: 
// Module Name: four_bit_add_sub_tb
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


module four_bit_add_sub_tb( );  
reg [3:0]a,b_in;
reg c_in;
wire [3:0]sum;
wire carry;
four_bit_add_sub uut(a,b_in,c_in,sum,carry);
integer i,k,j;
initial begin
for(k=0;k<2;k=k+1)begin
c_in=k;

for(i=0;i<16;i=i+1)begin
for(j=0;j<16;j=j+1)begin
a=i;
b_in=j;
#1;
end
end
end
$finish;
end
initial begin
$monitor("time=%0t sum of a=%d & b=%d and carry %b is %d and carry is %d",$time,a,b_in,c_in,sum,carry);
end
endmodule
