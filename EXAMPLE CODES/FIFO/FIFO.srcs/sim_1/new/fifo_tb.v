`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/08/2026 12:47:00 PM
// Design Name: 
// Module Name: fifo_tb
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


//module fifo_tb();
//reg clk,rst,wr_en,rd_en;
//reg[7:0]write_data;
//wire [7:0]read_data;
//wire full,empty;
//fifo uut(clk,rst,wr_en,rd_en,write_data,read_data,full,empty );
//initial
//clk=1'b0;
//always #5 clk=~clk;

//initial begin
//rst=1'b1;wr_en=1'b0;rd_en=1'b0;write_data=8'd00;#30;rst=1'b0;
//wr_en=1'b1;rd_en=1'b0;write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data= 8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//write_data=8'd23;#10;
//wr_en=1'b0;rd_en=1'b1;#5000;
//$finish;
//end
//initial begin
//$monitor("clk=%b rst=%b wr_en=%b rd_en=%b write_data=%b read_data=%b full=%b empty =%b",clk,rst,wr_en,rd_en,write_data,read_data,full,empty );
//end
//endmodule


`timescale 1ns/1ps

module fifo_tb;

reg clk;
reg rst;
reg wr_en;
reg rd_en;
reg [7:0] write_data;

wire [7:0] read_data;
wire full;
wire empty;

fifo uut(
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .write_data(write_data),
    .read_data(read_data),
    .full(full),
    .empty(empty)
);

// Clock generation
initial
    clk = 0;

always #5 clk = ~clk;

// Test sequence
integer i;

initial begin

    // Initialize
    rst = 1;
    wr_en = 0;
    rd_en = 0;
    write_data = 0;

    #20;
    rst = 0;

    //-------------------------
    // Write 16 values
    //-------------------------
    wr_en = 1;
    rd_en = 0;

    for(i=0;i<16;i=i+1) begin
        write_data = i+1;
        #10;
    end

    wr_en = 0;

    #20;

    //-------------------------
    // Read 16 values
    //-------------------------
    rd_en = 1;

    for(i=0;i<16;i=i+1) begin
        #10;
    end

    rd_en = 0;

    #20;

    $finish;

end

// Monitor
initial begin
    $monitor("Time=%0t rst=%b wr_en=%b rd_en=%b wr_data=%d rd_data=%d wr_ptr=%d rd_ptr=%d full=%b empty=%b",
             $time,
             rst,
             wr_en,
             rd_en,
             write_data,
             read_data,
             uut.wr_ptr,
             uut.rd_ptr,
             full,
             empty);
end

endmodule
