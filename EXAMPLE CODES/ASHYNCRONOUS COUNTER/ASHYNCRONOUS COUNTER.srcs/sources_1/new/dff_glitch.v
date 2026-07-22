`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/03/2026 11:04:29 AM
// Design Name: 
// Module Name: dff_glitch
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


module dff_glitch(input clk,rst,D,output reg Q,output  Qb);
always@(posedge clk)begin
if(rst)begin Q<=1'b0;//Qb<=1'b1;
//Qb<=~Q;
end
else begin
Q<=D;
//Qb<=~D;
end
end
assign Qb=~Q;
endmodule
