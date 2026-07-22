`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/18/2026 10:21:50 AM
// Design Name: 
// Module Name: clock_divider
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


module clock_divider(input clk,rst,output reg tick);
reg [26:0]count;
parameter COUNT=24_000_000;
always @(posedge clk)begin
if(rst)begin
count<=1'b0;
tick<=1'b0;
end
else begin
if(count==COUNT-1)begin
tick<=1;
count<=0;
end
else begin
count<=count+1;
tick<=0;
end
end
end
endmodule
