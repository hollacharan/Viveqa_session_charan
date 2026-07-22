`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/18/2026 10:25:23 AM
// Design Name: 
// Module Name: max7219_driver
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


module max7219_driver(
    input clk,             // 24 MHz board clock
    input rst,
    input [3:0] floor_val, // 0-7, value to show on digit 0
    output reg seg_clk,
    output reg seg_din,
    output reg seg_load
);

// ---- Slow the 24 MHz clock down for the MAX7219 serial bit rate ----
// 24 MHz / 32 = 750 kHz, well under the MAX7219's 10 MHz limit.
reg [4:0] div_cnt;
reg bit_en;
always @(posedge clk) begin
    if(rst) begin
        div_cnt <= 5'd0;
        bit_en  <= 1'b0;
    end
    else if(div_cnt == 5'd31) begin
        div_cnt <= 5'd0;
        bit_en  <= 1'b1;
    end
    else begin
        div_cnt <= div_cnt + 5'd1;
        bit_en  <= 1'b0;
    end
end

// ---- MAX7219 register addresses ----
localparam ADDR_DIGIT0     = 8'h01;
localparam ADDR_DIGIT1     = 8'h02;
localparam ADDR_DIGIT2     = 8'h03;
localparam ADDR_DIGIT3     = 8'h04;
localparam ADDR_DECODE     = 8'h09;
localparam ADDR_INTENSITY  = 8'h0A;
localparam ADDR_SCANLIMIT  = 8'h0B;
localparam ADDR_SHUTDOWN   = 8'h0C;
localparam ADDR_DISPTEST   = 8'h0F;

// ---- One-time init words sent before continuous digit0 updates begin ----
reg [15:0] init_words [0:7];
initial begin
    init_words[0] = {ADDR_SHUTDOWN,  8'h01}; // normal operation (not shutdown)
    init_words[1] = {ADDR_DECODE,    8'h0F}; // BCD decode enabled on digits 0-3
    init_words[2] = {ADDR_SCANLIMIT, 8'h03}; // scan digits 0-3 (4 digits)
    init_words[3] = {ADDR_INTENSITY, 8'h08}; // medium brightness
    init_words[4] = {ADDR_DISPTEST,  8'h00}; // display test off
    init_words[5] = {ADDR_DIGIT1,    8'h0F}; // blank digit 1
    init_words[6] = {ADDR_DIGIT2,    8'h0F}; // blank digit 2
    init_words[7] = {ADDR_DIGIT3,    8'h0F}; // blank digit 3
end

reg [2:0] word_idx;   // which init word we're on (0-7)
reg       init_done;
reg [15:0] shift_reg;
reg [3:0] bit_idx;    // 0-15
reg       phase;      // 0 = set data + clk low, 1 = pulse clk high (MAX7219 samples here)

localparam LOAD_WORD = 2'd0;
localparam SHIFT     = 2'd1;
localparam LATCH     = 2'd2;
localparam NEXT      = 2'd3;
reg [1:0] state;

wire [15:0] next_word = init_done ? {ADDR_DIGIT0, 4'h0, floor_val} : init_words[word_idx];

always @(posedge clk) begin
    if(rst) begin
        state     <= LOAD_WORD;
        word_idx  <= 3'd0;
        init_done <= 1'b0;
        bit_idx   <= 4'd0;
        phase     <= 1'b0;
        shift_reg <= 16'd0;
        seg_clk   <= 1'b0;
        seg_din   <= 1'b0;
        seg_load  <= 1'b0;
    end
    else if(bit_en) begin
        case(state)
            LOAD_WORD: begin
                shift_reg <= next_word;
                bit_idx   <= 4'd0;
                phase     <= 1'b0;
                seg_load  <= 1'b0;
                state     <= SHIFT;
            end

            SHIFT: begin
                if(phase == 1'b0) begin
                    seg_din <= shift_reg[15];
                    seg_clk <= 1'b0;
                    phase   <= 1'b1;
                end
                else begin
                    seg_clk   <= 1'b1; // rising edge -- MAX7219 samples DIN here
                    shift_reg <= {shift_reg[14:0], 1'b0};
                    phase     <= 1'b0;
                    if(bit_idx == 4'd15)
                        state <= LATCH;
                    else
                        bit_idx <= bit_idx + 4'd1;
                end
            end

            LATCH: begin
                seg_clk  <= 1'b0;
                seg_load <= 1'b1; // rising edge latches the word into its register
                state    <= NEXT;
            end

            NEXT: begin
                seg_load <= 1'b0;
                if(!init_done) begin
                    if(word_idx == 3'd7)
                        init_done <= 1'b1;
                    else
                        word_idx <= word_idx + 3'd1;
                end
                state <= LOAD_WORD; // loop forever, keeps digit0 refreshed
            end
        endcase
    end
end

endmodule

