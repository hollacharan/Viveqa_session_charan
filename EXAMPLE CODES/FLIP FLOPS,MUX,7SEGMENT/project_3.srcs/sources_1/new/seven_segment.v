`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/26/2026 02:31:56 PM
// Design Name: 
// Module Name: seven_segment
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


module seven_segment(
input [3:0]bcd,
output reg[7:0]seg
    );
always@(*)begin
case(bcd)
4'd0:seg=8'b11111100;
4'd1:seg=8'b01100000;
4'd2:seg=8'b11011010;
4'd3:seg=8'b11110010;
4'd4:seg=8'b01100100;
4'd5:seg=8'b10110110;
4'd6:seg=8'b10111110;
4'd7:seg=8'b11100000;
4'd8:seg=8'b11111110;
4'd9:seg=8'b11110110;
default:seg=8'b00000000;
endcase
end
endmodule
