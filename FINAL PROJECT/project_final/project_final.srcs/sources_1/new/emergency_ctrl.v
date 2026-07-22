//module emergency_call_controller(
//    input clk, rst,
//    input emergency_btn,      // now a single-cycle pulse, not a level
//    output uart_tx_pin
//);
//localparam MSG_LEN = 19;
//reg [7:0] msg [0:18];
//initial begin
//    msg[0]="A"; msg[1]="T"; msg[2]="D"; msg[3]="+";
//    msg[4]="9"; msg[5]="1"; msg[6]="9"; msg[7]="6";
//    msg[8]="3"; msg[9]="2"; msg[10]="9"; msg[11]="8";
//    msg[12]="4"; msg[13]="6"; msg[14]="5"; msg[15]="4";
//    msg[16]=";"; msg[17]=8'h0D; msg[18]=8'h0A;
//end

//reg btn_prev;
//wire btn_rise = emergency_btn & ~btn_prev;

//reg send; reg [7:0] tx_data; wire tx_busy;
//uart_tx #(.CLK_FREQ(24_000_000), .BAUD(9600)) u_uart (
//    .clk(clk), .rst(rst), .send(send), .data(tx_data),
//    .tx(uart_tx_pin), .busy(tx_busy)
//);

//localparam IDLE=2'd0, LOAD=2'd1, WAIT_TX=2'd2, NEXT_BYTE=2'd3;
//reg [1:0] state;
//reg [4:0] idx;

//always @(posedge clk) begin
//    if(rst) begin
//        btn_prev<=0; state<=IDLE; idx<=0; send<=0;
//    end
//    else begin
//        btn_prev <= emergency_btn;
//        send <= 1'b0;
//        case(state)
//            IDLE: if(btn_rise) begin idx<=0; state<=LOAD; end
//            LOAD: begin tx_data<=msg[idx]; send<=1; state<=WAIT_TX; end
//            WAIT_TX: if(tx_busy) state<=NEXT_BYTE;
//            NEXT_BYTE: if(!tx_busy) begin
//                if(idx==MSG_LEN-1) state<=IDLE;
//                else begin idx<=idx+1; state<=LOAD; end
//            end
//            default: state<=IDLE;
//        endcase
//    end
//end
//endmodule








`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: emergency_call_controller
// Description: On a rising edge of 'emergency_btn' (expects a clean, debounced,
//              single-cycle pulse from top_module), sends an AT dial command
//              to a GSM module over UART (relayed via Arduino Nano), byte by
//              byte: "ATD+919632984654;\r\n". Ignores further presses while a
//              call command is still being sent out.
//////////////////////////////////////////////////////////////////////////////////
module emergency_call_controller(
    input clk, rst,
    input emergency_btn,       // single-cycle pulse per press
    output uart_tx_pin
);

// ---- Dial command message: "ATD+919632984654;\r\n" (19 bytes) ----
localparam MSG_LEN = 19;
reg [7:0] msg [0:18];
initial begin
    msg[0]  = "A"; msg[1]  = "T"; msg[2]  = "D"; msg[3]  = "+";
    msg[4]  = "9"; msg[5]  = "1";                              // country code 91
    msg[6]  = "9"; msg[7]  = "6"; msg[8]  = "3"; msg[9]  = "2"; // your number:
    msg[10] = "9"; msg[11] = "8"; msg[12] = "4"; msg[13] = "6"; // 9632984654
    msg[14] = "5"; msg[15] = "4";
    msg[16] = ";"; msg[17] = 8'h0D; msg[18] = 8'h0A;            // ; \r \n
end

// ---- Edge-detect (safety net -- top_module should already send a pulse) ----
reg btn_prev;
wire btn_rise = emergency_btn & ~btn_prev;

// ---- UART TX instance ----
reg        send;
reg [7:0]  tx_data;
wire       tx_busy;

uart_tx #(.CLK_FREQ(24_000_000), .BAUD(9600)) u_uart (
    .clk(clk), .rst(rst),
    .send(send), .data(tx_data),
    .tx(uart_tx_pin), .busy(tx_busy)
);

localparam IDLE     = 2'd0;
localparam LOAD      = 2'd1;
localparam WAIT_TX   = 2'd2;
localparam NEXT_BYTE = 2'd3;

reg [1:0] state;
reg [4:0] idx; // 0..18

always @(posedge clk) begin
    if(rst) begin
        btn_prev <= 1'b0;
        state    <= IDLE;
        idx      <= 5'd0;
        send     <= 1'b0;
    end
    else begin
        btn_prev <= emergency_btn;
        send     <= 1'b0; // default: single-cycle pulse only

        case(state)
            IDLE: begin
                if(btn_rise) begin
                    idx   <= 5'd0;
                    state <= LOAD;
                end
            end

            LOAD: begin
                tx_data <= msg[idx];
                send    <= 1'b1;
                state   <= WAIT_TX;
            end

            WAIT_TX: begin
                if(tx_busy)
                    state <= NEXT_BYTE;
            end

            NEXT_BYTE: begin
                if(!tx_busy) begin
                    if(idx == MSG_LEN-1)
                        state <= IDLE;       // whole command sent
                    else begin
                        idx   <= idx + 5'd1;
                        state <= LOAD;
                    end
                end
            end

            default: state <= IDLE;
        endcase
    end
end

endmodule
