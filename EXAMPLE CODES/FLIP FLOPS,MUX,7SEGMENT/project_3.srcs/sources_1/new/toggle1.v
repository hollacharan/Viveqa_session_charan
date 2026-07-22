`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/26/2026 04:34:52 PM
// Design Name: 
// Module Name: toggle1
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


module mux2x1(
    input i0,
    input i1,
    input pulse,
    output y
);

assign y = (pulse) ? i1 : i0;

endmodule


module dff(
    input d,
    input clk,
    output reg q
);

initial begin
    q = 1'b0;
end

always @(posedge clk)
begin
    q <= d;
end

endmodule


module toggle1(
    input clk,
    input pulse,
    output q
);

wire q_int;
wire not_q;
wire d;

not(not_q, q_int);

mux2x1 m1(
    .i0(not_q),
    .i1(q_int),
    .pulse(pulse),
    .y(d)
);

dff ff(
    .d(d),
    .clk(clk),
    .q(q_int)
);

assign q = q_int;

endmodule
