`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/04/2026 08:19:36 PM
// Design Name: 
// Module Name: sync_counter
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


module sync_counter(input clk,rst,output [2:0]q,output[2:0]qb);
wire w1,w2,w3;
xor(w1,q[1],q[0]);
and(w2,q[0],q[1]);
xor(w3,w2,q[2]);

d_ff u1(clk,rst,qb[0],q[0],qb[0]);
d_ff u2(clk,rst,w1,q[1],qb[1]);
d_ff u3(clk,rst,w3,q[2],qb[2]);

endmodule
