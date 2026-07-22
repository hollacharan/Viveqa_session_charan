`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/30/2026 05:04:34 PM
// Design Name: 
// Module Name: password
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


module password(
input [7:0]sw,input confirm,output reg [7:0]leds,output reg buzz
    );
 always @(*)begin
if (confirm) begin
if (sw==8'b00000001 )begin
 leds=8'b11111111;
 buzz=1'b0;
end
else begin
 buzz= 1'b1;
 leds=8'b00000000;
 end
 end
else begin
buzz=1'b0;
leds=1'b00000000;
end
end
endmodule
