`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/26/2026 05:08:40 PM
// Design Name: 
// Module Name: toggle_both_tb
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
// Create Date: 06/26/2026 05:01:08 PM
// Design Name: 
// Module Name: toggle_tb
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


module toggle_both_tb;

reg clk;
reg pulse;
wire q;

toggle_both uut(
    .clk(clk),
    .pulse(pulse),
    .q(q)
);

initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

initial begin
    pulse = 1'b0;

    #10;
    pulse = 1'b1;

    #40;
    pulse = 1'b0;
    
    #10;pulse=1'b1;
    #5;pulse=1'b0;
    

    #20;
    pulse=1'b1;
    #20;pulse=1'b0;

    $finish;
end

initial begin
    $monitor("Time=%0t  clk=%b  pulse=%b  q=%b",
              $time, clk, pulse, q);
end

endmodule

