`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 04:20:13 PM
// Design Name: 
// Module Name: four_bit_adder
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


module four_bit_adder(
input [3:0]a,b,
output [3:0]sum,
output carry
 );
 wire [3:1]c;
full_adder uut(a[0],b[0],1'b0,sum[0],c[1]);
full_adder uut1(a[1],b[1],c[1],sum[1],c[2]);
full_adder uut2(a[2],b[2],c[2],sum[2],c[3]);
full_adder uut3(a[3],b[3],c[3],sum[3],carry);

endmodule
