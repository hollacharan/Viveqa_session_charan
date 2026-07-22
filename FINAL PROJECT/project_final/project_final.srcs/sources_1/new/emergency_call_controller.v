`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: uart_status_reporter
// Description: Sends live floor/door status once per tick. Preempts with a
//              distinct alert message when fire_active or emergency_active
//              rises, and a distinct "cleared" message when either falls.
//              Priority when multiple are pending: fire > emergency > status.
//////////////////////////////////////////////////////////////////////////////////
module uart_status_reporter(
    input clk, rst, tick,
    input [3:0] floor_val,
    input [1:0] door_phase,
    input fire_active,
    input emergency_active,
    output uart_tx_pin
);

reg send; reg [7:0] tx_data; wire tx_busy;
uart_tx #(.CLK_FREQ(24_000_000), .BAUD(9600)) u_uart (
    .clk(clk), .rst(rst), .send(send), .data(tx_data),
    .tx(uart_tx_pin), .busy(tx_busy)
);

// ---- Live status: "Floor:N Door:XXXXX  \r\n" (22 bytes) ----
localparam STATUS_LEN = 22;
reg [7:0] status_msg [0:21];
integer k;
always @(*) begin
    for(k=0;k<22;k=k+1) status_msg[k] = " ";
    status_msg[0]="F"; status_msg[1]="l"; status_msg[2]="o"; status_msg[3]="o";
    status_msg[4]="r"; status_msg[5]=":"; status_msg[6]="0"+floor_val; status_msg[7]=" ";
    status_msg[8]="D"; status_msg[9]="o"; status_msg[10]="o"; status_msg[11]="r"; status_msg[12]=":";
    case(door_phase)
        2'b01: begin status_msg[13]="O";status_msg[14]="P";status_msg[15]="E";status_msg[16]="N"; end
        2'b10: begin status_msg[13]="C";status_msg[14]="L";status_msg[15]="O";status_msg[16]="S";status_msg[17]="I";status_msg[18]="N";status_msg[19]="G"; end
        default: begin status_msg[13]="M";status_msg[14]="O";status_msg[15]="V";status_msg[16]="I";status_msg[17]="N";status_msg[18]="G"; end
    endcase
    status_msg[20]=8'h0D; status_msg[21]=8'h0A;
end

// ---- FIRE alert messages ----
localparam FON_LEN = 30;
reg [7:0] fire_on_msg [0:29];
initial begin
    fire_on_msg[0]="F";fire_on_msg[1]="I";fire_on_msg[2]="R";fire_on_msg[3]="E";fire_on_msg[4]="!";
    fire_on_msg[5]=" ";fire_on_msg[6]="G";fire_on_msg[7]="O";fire_on_msg[8]="I";fire_on_msg[9]="N";
    fire_on_msg[10]="G";fire_on_msg[11]=" ";fire_on_msg[12]="T";fire_on_msg[13]="O";fire_on_msg[14]=" ";
    fire_on_msg[15]="G";fire_on_msg[16]="R";fire_on_msg[17]="O";fire_on_msg[18]="U";fire_on_msg[19]="N";
    fire_on_msg[20]="D";fire_on_msg[21]="!";fire_on_msg[22]=" ";fire_on_msg[23]=" ";fire_on_msg[24]=" ";
    fire_on_msg[25]=" ";fire_on_msg[26]=" ";fire_on_msg[27]=" ";fire_on_msg[28]=8'h0D;fire_on_msg[29]=8'h0A;
end

localparam FOFF_LEN = 22;
reg [7:0] fire_off_msg [0:21];
initial begin
    fire_off_msg[0]="F";fire_off_msg[1]="I";fire_off_msg[2]="R";fire_off_msg[3]="E";fire_off_msg[4]=" ";
    fire_off_msg[5]="C";fire_off_msg[6]="L";fire_off_msg[7]="E";fire_off_msg[8]="A";fire_off_msg[9]="R";
    fire_off_msg[10]="E";fire_off_msg[11]="D";fire_off_msg[12]="!";fire_off_msg[13]=" ";fire_off_msg[14]=" ";
    fire_off_msg[15]=" ";fire_off_msg[16]=" ";fire_off_msg[17]=" ";fire_off_msg[18]=" ";fire_off_msg[19]=" ";
    fire_off_msg[20]=8'h0D;fire_off_msg[21]=8'h0A;
end

// ---- EMERGENCY alert messages ----
localparam EON_LEN = 35;
reg [7:0] emerg_on_msg [0:34];
initial begin
    emerg_on_msg[0]="E";emerg_on_msg[1]="M";emerg_on_msg[2]="E";emerg_on_msg[3]="R";emerg_on_msg[4]="G";
    emerg_on_msg[5]="E";emerg_on_msg[6]="N";emerg_on_msg[7]="C";emerg_on_msg[8]="Y";emerg_on_msg[9]="!";
    emerg_on_msg[10]=" ";emerg_on_msg[11]="G";emerg_on_msg[12]="O";emerg_on_msg[13]="I";emerg_on_msg[14]="N";
    emerg_on_msg[15]="G";emerg_on_msg[16]=" ";emerg_on_msg[17]="T";emerg_on_msg[18]="O";emerg_on_msg[19]=" ";
    emerg_on_msg[20]="G";emerg_on_msg[21]="R";emerg_on_msg[22]="O";emerg_on_msg[23]="U";emerg_on_msg[24]="N";
    emerg_on_msg[25]="D";emerg_on_msg[26]=" ";emerg_on_msg[27]="F";emerg_on_msg[28]="L";emerg_on_msg[29]="O";
    emerg_on_msg[30]="O";emerg_on_msg[31]="R";emerg_on_msg[32]="!";emerg_on_msg[33]=8'h0D;emerg_on_msg[34]=8'h0A;
end

localparam EOFF_LEN = 30;
reg [7:0] emerg_off_msg [0:29];
initial begin
    emerg_off_msg[0]="E";emerg_off_msg[1]="M";emerg_off_msg[2]="E";emerg_off_msg[3]="R";emerg_off_msg[4]="G";
    emerg_off_msg[5]="E";emerg_off_msg[6]="N";emerg_off_msg[7]="C";emerg_off_msg[8]="Y";emerg_off_msg[9]=" ";
    emerg_off_msg[10]="C";emerg_off_msg[11]="L";emerg_off_msg[12]="E";emerg_off_msg[13]="A";emerg_off_msg[14]="R";
    emerg_off_msg[15]="E";emerg_off_msg[16]="D";emerg_off_msg[17]="!";emerg_off_msg[18]=" ";emerg_off_msg[19]=" ";
    emerg_off_msg[20]=" ";emerg_off_msg[21]=" ";emerg_off_msg[22]=" ";emerg_off_msg[23]=" ";emerg_off_msg[24]=" ";
    emerg_off_msg[25]=" ";emerg_off_msg[26]=" ";emerg_off_msg[27]=" ";emerg_off_msg[28]=8'h0D;emerg_off_msg[29]=8'h0A;
end

// ---- Edge-detect + pending flags + byte-sender FSM, ALL in ONE always block ----
// (FIX: previously split into two always blocks, both driving the same
//  pending_* regs -- illegal multiple-driver situation. Now merged.)
reg pending_status, pending_fire_on, pending_fire_off, pending_emerg_on, pending_emerg_off;
reg fire_prev, emerg_prev;

localparam IDLE=2'd0, LOAD=2'd1, WAIT_ACC=2'd2, NEXT=2'd3;
reg [1:0] state;
reg [2:0] msg_sel;   // 0=status,1=fire_on,2=fire_off,3=emerg_on,4=emerg_off
reg [5:0] idx;
reg [5:0] cur_len;

always @(posedge clk) begin
    if(rst) begin
        pending_status<=0; pending_fire_on<=0; pending_fire_off<=0;
        pending_emerg_on<=0; pending_emerg_off<=0;
        fire_prev<=0; emerg_prev<=0;
        state<=IDLE; idx<=0; send<=0;
    end
    else begin
        // ---- set flags on events ----
        if(tick) pending_status <= 1'b1;

        fire_prev  <= fire_active;
        emerg_prev <= emergency_active;

        if(fire_active & ~fire_prev)        pending_fire_on  <= 1'b1;
        if(~fire_active & fire_prev)        pending_fire_off <= 1'b1;
        if(emergency_active & ~emerg_prev)  pending_emerg_on  <= 1'b1;
        if(~emergency_active & emerg_prev)  pending_emerg_off <= 1'b1;

        // ---- byte-sender FSM ----
        send <= 1'b0;
        case(state)
            IDLE: begin
                if(pending_fire_on) begin msg_sel<=1; cur_len<=FON_LEN; idx<=0; pending_fire_on<=0; state<=LOAD; end
                else if(pending_fire_off) begin msg_sel<=2; cur_len<=FOFF_LEN; idx<=0; pending_fire_off<=0; state<=LOAD; end
                else if(pending_emerg_on) begin msg_sel<=3; cur_len<=EON_LEN; idx<=0; pending_emerg_on<=0; state<=LOAD; end
                else if(pending_emerg_off) begin msg_sel<=4; cur_len<=EOFF_LEN; idx<=0; pending_emerg_off<=0; state<=LOAD; end
                else if(pending_status) begin msg_sel<=0; cur_len<=STATUS_LEN; idx<=0; pending_status<=0; state<=LOAD; end
            end
            LOAD: begin
                case(msg_sel)
                    3'd0: tx_data <= status_msg[idx];
                    3'd1: tx_data <= fire_on_msg[idx];
                    3'd2: tx_data <= fire_off_msg[idx];
                    3'd3: tx_data <= emerg_on_msg[idx];
                    default: tx_data <= emerg_off_msg[idx];
                endcase
                send  <= 1'b1;
                state <= WAIT_ACC;
            end
            WAIT_ACC: if(tx_busy) state <= NEXT;
            NEXT: if(!tx_busy) begin
                if(idx == cur_len-1) state <= IDLE;
                else begin idx <= idx+1; state <= LOAD; end
            end
        endcase
    end
end

endmodule



