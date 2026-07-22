`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/26/2026 02:50:15 PM
// Design Name: 
// Module Name: seven_seg_tb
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


module seven_seg_tb();
reg [3:0]bcd;
wire[7:0]seg;
integer i;
seven_segment uut(bcd,seg);
initial begin
for(i=0;i<10;i=i+1)begin
bcd=i;
#10;
end
$finish;
end
initial
$monitor("time=%0t bcd=%d seg=%b",$time,bcd,seg);
endmodule
