`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/08/2026 12:22:59 PM
// Design Name: 
// Module Name: fifo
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

module fifo(clk,rst,wr_en,rd_en,write_data,read_data,full,empty );

input clk,rst;
input wr_en,rd_en;
input [7:0]write_data;
output reg[7:0]read_data;
output full,empty;
reg[7:0]mem[0:15];
reg [4:0]wr_ptr,rd_ptr;
reg btn_d,wr_pulse,rd_pulse;
wire btn;
assign empty=wr_ptr==rd_ptr;
assign full=((wr_ptr[4]!=rd_ptr[4])&&(wr_ptr[3:0]==rd_ptr[3:0]));
//write logic
 
always@(posedge clk)begin
   btn_d <= btn;
    wr_pulse <= btn & ~btn_d;
if(rst)begin
wr_ptr<=5'b0;
end else if(wr_pulse && !full)begin
    mem[wr_ptr[3:0]]<=write_data;
    wr_ptr<=wr_ptr+1;
    end
    end
 //read logic
always@(posedge clk)begin
 btn_d <= btn;
    rd_pulse <= btn & ~btn_d;
if(rst)begin
rd_ptr<=5'b0;
read_data<=8'b0;
end else if (rd_pulse && !empty)begin
read_data<=mem[rd_ptr[3:0]];
rd_ptr<=rd_ptr+1;
end
end

endmodule
