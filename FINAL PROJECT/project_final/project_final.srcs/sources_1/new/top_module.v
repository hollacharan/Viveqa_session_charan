//`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////////////////
//// Module Name: top_module
//// Description: Fire button -> forces lift recall to ground floor, holds door
////              open until released (toggle). Emergency button -> fires a
////              ONE-SHOT dial command (ATD+...) over its own UART pin; does
////              NOT affect lift movement. uart_tx (status reporter) and
////              gsm_uart_tx (dial controller) are two independent UART lines.
////////////////////////////////////////////////////////////////////////////////////
//module top_module(
//    input clk, rst,
//    input  [7:0] sw,
//    input        fire_btn_raw,
//    input        emergency_btn_raw,
//    output       seg_din,
//    output       seg_clk,
//    output       seg_load,
//    output       led_reached,
//    output       led_blink,
//    output [7:0] led_pending,
//    output       led_fire,
//    output       uart_tx,        // continuous floor/door status -> PuTTY
//    output       gsm_uart_tx     // one-shot dial command -> GSM module (or PuTTY, no HW yet)
//);

//wire tick;
//wire [7:0] req_pulse;
//wire [3:0] current_floor;
//wire [1:0] door_phase;

//wire fire_btn_clean, emergency_btn_clean;
//wire fire_active;
//wire force_recall = fire_active;   // ONLY fire triggers recall now

//clock_divider u_clkdiv (.clk(clk), .rst(rst), .tick(tick));
//button        u_button (.clk(clk), .rst(rst), .hex(sw), .req_pulse(req_pulse));

//// ---- Debounce both buttons ----
//debounce #(.CLK_FREQ(24_000_000), .DEBOUNCE_MS(20)) u_debounce_fire (
//    .clk(clk), .rst(rst), .btn_in(fire_btn_raw), .btn_out(fire_btn_clean)
//);
//debounce #(.CLK_FREQ(24_000_000), .DEBOUNCE_MS(20)) u_debounce_emerg (
//    .clk(clk), .rst(rst), .btn_in(emergency_btn_raw), .btn_out(emergency_btn_clean)
//);

//// ---- Fire: toggle latch (press = engage recall, press again = release) ----
//fire_alarm_ctrl u_fire (
//    .clk(clk), .rst(rst), .btn_clean(fire_btn_clean), .fire_active(fire_active)
//);
//assign led_fire = fire_active;

//// ---- Emergency: ONE-SHOT pulse on press, does NOT latch/hold ----
//reg emerg_btn_prev;
//always @(posedge clk) begin
//    if(rst) emerg_btn_prev <= 1'b0;
//    else emerg_btn_prev <= emergency_btn_clean;
//end
//wire emergency_pulse = emergency_btn_clean & ~emerg_btn_prev;

//lift_project u_lift (
//    .clk(clk), .rst(rst), .tick(tick),
//    .req_pulse(req_pulse),
//    .force_recall(force_recall),
//    .current_floor(current_floor),
//    .reached(led_reached),
//    .blink(led_blink),
//    .pending(led_pending),
//    .door_phase(door_phase)
//);

//max7219_driver u_display (
//    .clk(clk), .rst(rst),
//    .floor_val(current_floor),
//    .seg_clk(seg_clk), .seg_din(seg_din), .seg_load(seg_load)
//);

//// ---- Continuous status + fire alerts, over its own UART pin ----
//uart_status_reporter u_uart_report (
//    .clk(clk), .rst(rst), .tick(tick),
//    .floor_val(current_floor),
//    .door_phase(door_phase),
//    .fire_active(fire_active),
//    .uart_tx_pin(uart_tx)
//);

//// ---- Dial command, fired once per emergency press, own UART pin ----
//emergency_call_controller u_emergency (
//    .clk(clk), .rst(rst),
//    .emergency_btn(emergency_pulse),
//    .uart_tx_pin(gsm_uart_tx)
//);




//endmodule






module top_module(
    input clk, rst,
    input  [7:0] sw,
    input        fire_btn_raw,
    input        emergency_btn_raw,
    input        esp_to_fpga_rx,     // NEW: from ESP32 TX (GPIO21) -- remote floor calls
    output       seg_din,
    output       seg_clk,
    output       seg_load,
    output       led_reached,
    output       led_blink,
    output [7:0] led_pending,
    output       led_fire,
    output       uart_tx,
    output       gsm_uart_tx
);

wire tick;
wire [7:0] req_pulse_sw;
wire [7:0] req_pulse_remote;
wire [7:0] req_pulse = req_pulse_sw | req_pulse_remote;  // NEW: combine both sources
wire [3:0] current_floor;
wire [1:0] door_phase;

wire fire_btn_clean, emergency_btn_clean;
wire fire_active;
wire force_recall = fire_active;

clock_divider u_clkdiv (.clk(clk), .rst(rst), .tick(tick));
button        u_button (.clk(clk), .rst(rst), .hex(sw), .req_pulse(req_pulse_sw));

// ---- NEW: receive remote floor-call commands from ESP32 ----
wire [7:0] esp_rx_data;
wire       esp_rx_ready;

uart_rx #(.CLK_FREQ(24_000_000), .BAUD(9600)) u_uart_rx (
    .clk(clk), .rst(rst),
    .rx(esp_to_fpga_rx),
    .data(esp_rx_data),
    .data_ready(esp_rx_ready)
);

remote_call_decoder u_remote_decode (
    .clk(clk), .rst(rst),
    .rx_data(esp_rx_data),
    .rx_ready(esp_rx_ready),
    .remote_req_pulse(req_pulse_remote)
);

debounce #(.CLK_FREQ(24_000_000), .DEBOUNCE_MS(20)) u_debounce_fire (
    .clk(clk), .rst(rst), .btn_in(fire_btn_raw), .btn_out(fire_btn_clean)
);
debounce #(.CLK_FREQ(24_000_000), .DEBOUNCE_MS(20)) u_debounce_emerg (
    .clk(clk), .rst(rst), .btn_in(emergency_btn_raw), .btn_out(emergency_btn_clean)
);

fire_alarm_ctrl u_fire (
    .clk(clk), .rst(rst), .btn_clean(fire_btn_clean), .fire_active(fire_active)
);
assign led_fire = fire_active;

reg emerg_btn_prev;
always @(posedge clk) begin
    if(rst) emerg_btn_prev <= 0;
    else emerg_btn_prev <= emergency_btn_clean;
end
wire emergency_pulse = emergency_btn_clean & ~emerg_btn_prev;

lift_project u_lift (
    .clk(clk), .rst(rst), .tick(tick),
    .req_pulse(req_pulse),           // now the COMBINED pulse
    .force_recall(force_recall),
    .current_floor(current_floor),
    .reached(led_reached),
    .blink(led_blink),
    .pending(led_pending),
    .door_phase(door_phase)
);

max7219_driver u_display (
    .clk(clk), .rst(rst),
    .floor_val(current_floor),
    .seg_clk(seg_clk), .seg_din(seg_din), .seg_load(seg_load)
);

uart_status_reporter u_uart_report (
    .clk(clk), .rst(rst), .tick(tick),
    .floor_val(current_floor),
    .door_phase(door_phase),
    .fire_active(fire_active),
    .uart_tx_pin(uart_tx)
);

emergency_call_controller u_emergency (
    .clk(clk), .rst(rst),
    .emergency_btn(emergency_pulse),
    .uart_tx_pin(gsm_uart_tx)
);

endmodule