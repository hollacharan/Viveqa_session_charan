`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: remote_call_decoder
// Description: Converts a received ASCII digit byte ('0'-'7') into a one-hot,
//              single-cycle pulse on the matching bit of remote_req_pulse --
//              same format as the switch-based req_pulse, so it can be ORed
//              directly into the same pending register.
//////////////////////////////////////////////////////////////////////////////////
module remote_call_decoder(
    input clk, rst,
    input [7:0] rx_data,
    input       rx_ready,
    output reg [7:0] remote_req_pulse
);

always @(posedge clk) begin
    if(rst) begin
        remote_req_pulse <= 8'd0;
    end
    else begin
        remote_req_pulse <= 8'd0; // default: pulse clears every cycle
        if(rx_ready) begin
            case(rx_data)
                "0": remote_req_pulse <= 8'b0000_0001;
                "1": remote_req_pulse <= 8'b0000_0010;
                "2": remote_req_pulse <= 8'b0000_0100;
                "3": remote_req_pulse <= 8'b0000_1000;
                "4": remote_req_pulse <= 8'b0001_0000;
                "5": remote_req_pulse <= 8'b0010_0000;
                "6": remote_req_pulse <= 8'b0100_0000;
                "7": remote_req_pulse <= 8'b1000_0000;
                default: remote_req_pulse <= 8'd0; // ignore invalid bytes
            endcase
        end
    end
end

endmodule