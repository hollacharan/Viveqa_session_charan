`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: uart_tx
// Description: Simple 8N1 UART transmitter. Pulse 'send' high for one clock
//              with 'data' valid; 'busy' stays high until the byte (start +
//              8 data bits + stop) has been fully shifted out on 'tx'.
//////////////////////////////////////////////////////////////////////////////////
module uart_tx #(
    parameter CLK_FREQ = 24_000_000,
    parameter BAUD     = 9600
)(
    input clk, rst,
    input send,
    input [7:0] data,
    output reg tx,
    output reg busy
);

localparam integer DIV = CLK_FREQ / BAUD; // clock ticks per UART bit

reg [15:0] baud_cnt;
reg [3:0]  bit_idx;   // 0=start,1-8=data,9=stop
reg [9:0]  shift_reg; // {stop, data[7:0], start}

always @(posedge clk) begin
    if(rst) begin
        tx        <= 1'b1; // idle = high
        busy      <= 1'b0;
        baud_cnt  <= 16'd0;
        bit_idx   <= 4'd0;
        shift_reg <= 10'b1111111111;
    end
    else if(!busy) begin
        tx <= 1'b1;
        if(send) begin
            shift_reg <= {1'b1, data, 1'b0}; // stop, data, start (LSB first below)
            busy      <= 1'b1;
            baud_cnt  <= 16'd0;
            bit_idx   <= 4'd0;
        end
    end
    else begin
        if(baud_cnt == DIV-1) begin
            baud_cnt <= 16'd0;
            tx       <= shift_reg[0];
            shift_reg <= {1'b1, shift_reg[9:1]};
            if(bit_idx == 4'd9)
                busy <= 1'b0;      // just sent the stop bit
            else
                bit_idx <= bit_idx + 4'd1;
        end
        else
            baud_cnt <= baud_cnt + 16'd1;
    end
end

endmodule
