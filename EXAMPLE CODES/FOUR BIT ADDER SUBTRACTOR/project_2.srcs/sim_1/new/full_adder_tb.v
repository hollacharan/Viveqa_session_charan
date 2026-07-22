`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 03:23:40 PM
// Design Name: 
// Module Name: full_adder_tb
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


module full_adder_tb(

    );
reg a,b,c_in;
wire sum,carry;
full_adder uut(.a(a),.b(b),.c_in(c_in),.sum(sum),.carry(carry));
integer i;
initial begin
//a=1'b0;b=1'b0;c_in=1'b0;#10;
//a=1'b0;b=1'b1;c_in=1'b0;#10;
//a=1'b1;b=1'b0;c_in=1'b0;#10;
//a=1'b1;b=1'b1;c_in=1'b0;#10;
//a=1'b0;b=1'b0;c_in=1'b1;#10;
//a=1'b0;b=1'b1;c_in=1'b1;#10;
//a=1'b1;b=1'b0;c_in=1'b1;#10;
//a=1'b1;b=1'b1;c_in=1'b1;#10;
for (i=0;i<8;i=i+1)begin
{a,b,c_in}=i[2:0];
#10;
end
$finish;
end

endmodule
