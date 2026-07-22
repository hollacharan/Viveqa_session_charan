`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/26/2026 05:15:16 PM
// Design Name: 
// Module Name: clk_toggle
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

module dff(
    input d,
    input clk,
    output reg q
);

initial begin
    q = 1'b0;
end

always @(posedge clk or negedge clk)
begin
    q <= d;
end

endmodule

module clk_toggle(
input clk,output  q
    );
   wire not_q;
    not(not_q,q);
 dff uut(not_q,clk,q);

    
endmodule
