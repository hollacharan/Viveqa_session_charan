`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: fire_alarm_ctrl
// Description: Toggle latch for the fire alarm push-button. Assumes btn_in is
//              ALREADY debounced (fed from the shared debounce module in top).
//              First press -> fire_active=1 (forces recall). Second press ->
//              fire_active=0 (releases back to normal service).
//////////////////////////////////////////////////////////////////////////////////
module fire_alarm_ctrl(
    input clk, rst,
    input btn_clean,        // debounced button input
    output reg fire_active
);
reg btn_prev;
always @(posedge clk) begin
    if(rst) begin
        btn_prev <= 0;
        fire_active <= 0;
    end
    else begin
        btn_prev <= btn_clean;
        if(btn_clean & ~btn_prev)
            fire_active <= ~fire_active;
    end
end
endmodule
