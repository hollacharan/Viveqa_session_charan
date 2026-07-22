`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/01/2026 10:38:39 AM
// Design Name: 
// Module Name: alu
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


module alu1(
input [3:0]sw1,input [3:0]sw2,input [15:0]btn,output reg[7:0]led);
always @(*)begin
led=8'b0;
if(btn[0])begin
 led=sw1+sw2;
end
else if(btn[1])begin
 led=sw1-sw2;
end
else if(btn[2])begin
 led=sw1&sw2;
end
else if(btn[3])begin
 led=sw1|sw2;
end 
else if (btn[4])begin
 led=sw1<<sw2;
end
else if (btn[5])begin
 led=sw1>>sw2;
end
else if (btn[6])begin
 led=sw1^sw2;
end
else if (btn[7])begin
 led=~sw1;
end
else if (btn[8])begin
 led=sw1*sw2;
end
else if (btn[9])begin
if(sw2!=0)begin
 led=sw1/sw2;
 end
 else begin
 led=8'b0;
 end
end
else if (btn[10])begin
 led=~(sw1&sw2);
end
else if (btn[11])begin
 led=sw1<<2;
end
else if (btn[12])begin
 led=sw1>>2;
end
else if (btn[13])begin
 led=~(sw1|sw2);
end
else if (btn[14])begin
 led=sw1+1;
end
else if (btn[15])begin
 led=sw2+1;
end
else
led=8'b0;
end
endmodule

