`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: uart_rx
// Description: Simple 8N1 UART receiver. Detects the start bit, samples the
//              middle of each bit period, and pulses 'data_ready' for one
//              clock cycle once a full byte has been received.
//////////////////////////////////////////////////////////////////////////////////
module uart_rx #(
    parameter CLK_FREQ = 24_000_000,
    parameter BAUD     = 9600
)(
    input  clk, rst,
    input  rx,
    output reg [7:0] data,
    output reg       data_ready
);

localparam integer DIV = CLK_FREQ / BAUD;
localparam integer HALF_DIV = DIV / 2;

localparam IDLE  = 2'd0;
localparam START = 2'd1;
localparam DATA  = 2'd2;
localparam STOP  = 2'd3;

reg [1:0] state;
reg [15:0] baud_cnt;
reg [3:0]  bit_idx;
reg [7:0]  shift_reg;
reg        rx_sync0, rx_sync1;

always @(posedge clk) begin
    if(rst) begin
        rx_sync0 <= 1'b1;
        rx_sync1 <= 1'b1;
    end
    else begin
        rx_sync0 <= rx;
        rx_sync1 <= rx_sync0; // 2-FF synchronizer
    end
end

always @(posedge clk) begin
    if(rst) begin
        state      <= IDLE;
        baud_cnt   <= 0;
        bit_idx    <= 0;
        shift_reg  <= 0;
        data       <= 0;
        data_ready <= 0;
    end
    else begin
        data_ready <= 1'b0; // default: single-cycle pulse only

        case(state)
            IDLE: begin
                if(rx_sync1 == 1'b0) begin // start bit detected (line goes low)
                    baud_cnt <= 0;
                    state    <= START;
                end
            end

            START: begin
                if(baud_cnt == HALF_DIV-1) begin
                    if(rx_sync1 == 1'b0) begin // confirm still low at mid-bit
                        baud_cnt <= 0;
                        bit_idx  <= 0;
                        state    <= DATA;
                    end
                    else
                        state <= IDLE; // false start, glitch
                end
                else
                    baud_cnt <= baud_cnt + 1;
            end

            DATA: begin
                if(baud_cnt == DIV-1) begin
                    baud_cnt <= 0;
                    shift_reg <= {rx_sync1, shift_reg[7:1]}; // LSB first
                    if(bit_idx == 4'd7)
                        state <= STOP;
                    else
                        bit_idx <= bit_idx + 1;
                end
                else
                    baud_cnt <= baud_cnt + 1;
            end

            STOP: begin
                if(baud_cnt == DIV-1) begin
                    baud_cnt   <= 0;
                    data       <= shift_reg;
                    data_ready <= 1'b1; // byte complete
                    state      <= IDLE;
                end
                else
                    baud_cnt <= baud_cnt + 1;
            end

            default: state <= IDLE;
        endcase
    end
end

endmodule

