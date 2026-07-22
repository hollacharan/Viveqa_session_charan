`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 05:09:25 PM
// Design Name: 
// Module Name: four_bit_add_sub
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


module four_bit_add_sub(
input [3:0]a,b_in,
input c_in,
output [3:0]sum,
output carry
 );
wire [3:0]b;
xor(b[0],b_in[0],c_in);
xor(b[1],b_in[1],c_in);
xor(b[2],b_in[2],c_in);
xor(b[3],b_in[3],c_in);
wire [3:1]c;
full_adder uut(a[0],b[0],c_in,sum[0],c[1]);
full_adder uut1(a[1],b[1],c[1],sum[1],c[2]);
full_adder uut2(a[2],b[2],c[2],sum[2],c[3]);
full_adder uut3(a[3],b[3],c[3],sum[3],carry);
endmodule
