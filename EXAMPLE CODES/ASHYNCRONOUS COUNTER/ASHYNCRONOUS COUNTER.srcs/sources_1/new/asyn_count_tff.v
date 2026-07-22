`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/03/2026 12:17:24 PM
// Design Name: 
// Module Name: asyn_count_tff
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


module asy_counter(input clk,rst,T,output reg Q,output Qb);
always@(posedge clk)begin
if (rst)
Q<=1'b0;
else if(T)
Q<=~Q;
else Q<=Q;
end
assign Qb=~Q;
endmodule
