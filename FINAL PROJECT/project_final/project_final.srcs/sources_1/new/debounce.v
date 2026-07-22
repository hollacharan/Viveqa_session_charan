`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/18/2026 12:57:38 PM
// Design Name: 
// Module Name: debounce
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


`timescale 1ns / 1ps
module debounce #(
    parameter CLK_FREQ = 24_000_000,
    parameter DEBOUNCE_MS = 20
)(
    input clk, rst,
    input btn_in,
    output reg btn_out
);
localparam integer MAX_CNT = (CLK_FREQ / 1000) * DEBOUNCE_MS;
reg [$clog2(MAX_CNT):0] cnt;
reg btn_sync0, btn_sync1;

always @(posedge clk) begin
    if(rst) begin
        btn_sync0 <= 0; btn_sync1 <= 0;
        cnt <= 0; btn_out <= 0;
    end
    else begin
        btn_sync0 <= btn_in;
        btn_sync1 <= btn_sync0; // 2-FF synchronizer

        if(btn_sync1 == btn_out)
            cnt <= 0;
        else begin
            cnt <= cnt + 1;
            if(cnt >= MAX_CNT-1) begin
                btn_out <= btn_sync1;
                cnt <= 0;
            end
        end
    end
end
endmodule
