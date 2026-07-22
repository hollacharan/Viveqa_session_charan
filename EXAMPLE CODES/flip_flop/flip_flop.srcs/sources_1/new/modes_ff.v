`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/29/2026 05:10:25 PM
// Design Name: 
// Module Name: modes_ff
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


module modes_ff(
input a,b,clk,rst,input[1:0]mode,output reg q,qb);
wire q_d, qb_d;
wire q_tff, qb_tff;
wire q_jk, qb_jk;
d_ff_mode uut(.a(a),.clk(clk),.rst(rst),.q(q_d),.qb(qb_d));
t_ff uut1(.a(a),.clk(clk),.rst(rst),.q(q_tff),.qb(qb_tff));
jk_ff1 uut2(.a(a),.b(b),.clk(clk),.rst(rst),.q(q_jk),.qb(qb_jk));
always @(*) begin
case (mode) 
2'b00:begin 
q=q_d;
qb=qb_d; 
end

2'b01:begin
q=q_tff;
qb=qb_tff;
end

2'b10:begin
q=q_jk;
qb=qb_jk;
end
endcase
end
endmodule
