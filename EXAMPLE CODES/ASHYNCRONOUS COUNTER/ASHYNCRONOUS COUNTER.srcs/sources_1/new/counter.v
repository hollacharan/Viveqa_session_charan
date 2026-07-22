`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/03/2026 12:03:47 PM
// Design Name: 
// Module Name: counter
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


module counter(input clk,rst,output [3:0]count);
wire [3:0]Qb;
 asy_counter uut1( clk,rst,1'b1, count[0], Qb[0]);
  asy_counter uut2( Qb[0],rst,1'b1, count[1], Qb[1]);
asy_counter uut3( Qb[1],rst,1'b1, count[2], Qb[2]);
 asy_counter uut4( Qb[2],rst,1'b1, count[3], Qb[3]);


endmodule
