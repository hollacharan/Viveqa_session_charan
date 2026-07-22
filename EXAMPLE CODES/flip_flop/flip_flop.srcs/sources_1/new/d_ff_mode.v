`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/29/2026 04:47:10 PM
// Design Name: 
// Module Name: d_ff_mode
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


module d_ff_mode(
input a,rst,clk,
output reg q,output qb);
always @(posedge clk)begin
if(rst)
q<=1'b0;
else begin
q<=a;
end
end
assign qb=~q;

endmodule


module t_ff(input a,clk,rst,
output  q,output qb);
wire w1;
xor(w1,q,a);
d_ff_mode uut(w1,rst,clk,q,qb);
endmodule


module jk_ff1(input a,b,clk,rst,output q,qb);
wire w1,w2,w3,w4;
not(w4,b);
and(w1,a,qb);
and (w2,w4,q);
or(w3,w1,w2);
d_ff_mode uut1(w3,rst,clk,q,qb);
endmodule



