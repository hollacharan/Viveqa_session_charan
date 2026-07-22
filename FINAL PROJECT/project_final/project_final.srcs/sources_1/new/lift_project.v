//`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/18/2026 10:24:26 AM
// Design Name: 
// Module Name: lift_project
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
//////////////////////////////////////////////////////////////////////////////////
// Module Name: lift_project
// Description: SCAN-algorithm lift with door-open/close timing. Added
//              'force_recall' input: when high (fire OR emergency active),
//              ignores all pending calls and drives straight to floor 0,
//              holding the door open there until force_recall is released.
//////////////////////////////////////////////////////////////////////////////////
module lift_project(
    input clk, rst, tick,
    input  [7:0] req_pulse,
    input        force_recall,        // NEW: fire_active | emergency_active
    output reg [3:0] current_floor,
    output reg reached,
    output reg blink,
    output reg [7:0] pending,
    output reg [1:0] door_phase
);

localparam IDLE=3'd0, BLINK_ON=3'd1, BLINK_OFF=3'd2, MOVE=3'd3, DOOR_OPEN=3'd4, DOOR_CLOSE=3'd5;
parameter DOOR_OPEN_TICKS = 3;
parameter DOOR_CLOSE_TICKS = 2;

reg [2:0] state;
reg [3:0] target_floor;
reg       direction;
reg [3:0] door_timer;
reg [3:0] next_floor;

reg has_above, has_below;
reg [3:0] nearest_above, nearest_below;
integer i;
always @(*) begin
    has_above = 0; has_below = 0;
    nearest_above = current_floor; nearest_below = current_floor;
    for(i=0;i<8;i=i+1) begin
        if(i[3:0]>current_floor && pending[i] && !has_above) begin has_above=1; nearest_above=i[3:0]; end
        if(i[3:0]<current_floor && pending[i]) begin has_below=1; nearest_below=i[3:0]; end
    end
end

always @(posedge clk) begin
    if(rst) begin
        state<=IDLE; current_floor<=0; target_floor<=0; blink<=0; reached<=1;
        pending<=0; direction<=1; door_phase<=0; door_timer<=0; next_floor<=0;
    end
    else begin
        // Don't latch new calls while forced recall is active
        if(!force_recall)
            pending <= pending | req_pulse;

        if(force_recall) begin
            // Wipe queued floors and lock the target to ground -- but let
            // the SAME state machine below carry us there step by step,
            // at the SAME speed/blink pattern as normal movement.
            pending      <= 8'd0;
            direction    <= 1'b0;
            target_floor <= 4'd0;

            if(tick) begin
                case(state)
                    IDLE: begin
                        if(current_floor != 4'd0) begin
                            reached <= 0;
                            state   <= BLINK_ON;   // start moving toward 0
                        end
                        else begin
                            reached    <= 1'b1;     // already at ground, hold door open
                            door_phase <= 2'b01;
                        end
                    end
                    BLINK_ON: begin blink<=1; state<=BLINK_OFF; end
                    BLINK_OFF: begin blink<=0; state<=MOVE; end
                    MOVE: begin
                        next_floor = current_floor - 1;  // always moving down to 0
                        current_floor <= next_floor;
                        if(next_floor == 4'd0)
                            state <= DOOR_OPEN;
                        else
                            state <= BLINK_ON;   // keep stepping down, one floor at a time
                    end
                    DOOR_OPEN: begin
                        reached    <= 1;
                        door_phase <= 2'b01;   // hold OPEN at ground while force_recall stays high
                    end
                    default: state <= IDLE;
                endcase
            end
        end
        else if(tick) begin
            case(state)
                IDLE: begin
                    blink<=0; reached<=1;
                    if(direction) begin
                        if(has_above) begin target_floor<=nearest_above; reached<=0; state<=BLINK_ON; end
                        else if(has_below) begin direction<=0; target_floor<=nearest_below; reached<=0; state<=BLINK_ON; end
                    end else begin
                        if(has_below) begin target_floor<=nearest_below; reached<=0; state<=BLINK_ON; end
                        else if(has_above) begin direction<=1; target_floor<=nearest_above; reached<=0; state<=BLINK_ON; end
                    end
                end
                BLINK_ON: begin blink<=1; state<=BLINK_OFF; end
                BLINK_OFF: begin blink<=0; state<=MOVE; end
                MOVE: begin
                    if(current_floor<target_floor) next_floor = current_floor+1;
                    else next_floor = current_floor-1;
                    current_floor <= next_floor;
                    if((next_floor==target_floor) || pending[next_floor]) state<=DOOR_OPEN;
                    else state<=BLINK_ON;
                end
                DOOR_OPEN: begin
                    reached<=1; door_phase<=2'b01; pending[current_floor]<=0;
                    if(door_timer==DOOR_OPEN_TICKS-1) begin door_timer<=0; state<=DOOR_CLOSE; end
                    else door_timer<=door_timer+1;
                end
                DOOR_CLOSE: begin
                    door_phase<=2'b10;
                    if(door_timer==DOOR_CLOSE_TICKS-1) begin
                        door_timer<=0; door_phase<=2'b00;
                        if(current_floor==target_floor) state<=IDLE;
                        else state<=BLINK_ON;
                    end
                    else door_timer<=door_timer+1;
                end
                default: state<=IDLE;
            endcase
        end
    end
end
endmodule
