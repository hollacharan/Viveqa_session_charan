`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/26/2026 05:06:51 PM
// Design Name: 
// Module Name: toggle_both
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


//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/26/2026 04:57:51 PM
// Design Name: 
// Module Name: toggle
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


module toggle_both(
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
    .i1(not_q),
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

