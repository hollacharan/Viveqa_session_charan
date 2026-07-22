`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/30/2026 03:55:50 PM
// Design Name: 
// Module Name: hexa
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


module hexa(
input [15:0]keypad,
output reg[3:0]display);
always @(*)begin
case(keypad)
16'h0:display=4'b0000;
16'h1:display=4'b0001;
16'h2:display=4'b0010;
16'h3:display=4'b0011;
16'h4:display=4'b0100;
16'h5:display=4'b0101;
16'h6:display=4'b0110;
16'h7:display=4'b0111;
16'h8:display=4'b1000;
16'h9:display=4'b1001;
16'h10:display=4'b1010;
16'h11:display=4'b1011;
16'h12:display=4'b1100;
16'h13:display=4'b1101;
16'h14:display=4'b1110;
16'h15:display=4'b1111;
default :display=4'b0000;
endcase
end

endmodule
