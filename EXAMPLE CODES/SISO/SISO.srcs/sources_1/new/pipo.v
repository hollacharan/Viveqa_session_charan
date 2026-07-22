`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/01/2026 12:26:39 PM
// Design Name: 
// Module Name: pipo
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


//module mux(input a,b,sel,output q);
//assign q=sel?a:b;
//endmodule


//module dff(input a,clk,output reg q,output qb);
//always @(posedge clk)begin
//q<=a;
//end
//assign qb=~q;



module PISO(clk,rst,data_in,load,shift,data_out);
input clk,rst;
input [3:0]data_in;
input load,shift;output reg data_out;
reg[3:0]data_reg;
reg [1:0]count;
reg shift_d;
wire pos_shift;
always@(posedge clk)begin
if(rst)begin
count<=2'b0;
data_reg<=4'b0;
data_out<=1'b0;
end else begin
if(load)data_reg<=data_in;
else if(pos_shift)begin
data_out<=data_reg[count];
count<=count+1;
if(count==4)begin
data_reg=4'b0000;
end

end
end
end

always@(posedge clk)begin
if(rst)begin
shift_d<=1'b0;
end 
else begin 
shift_d<=shift;
end
end
assign pos_shift=~shift_d&shift;
endmodule