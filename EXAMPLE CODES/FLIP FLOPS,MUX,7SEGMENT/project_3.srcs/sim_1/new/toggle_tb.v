module toggle_tb;

reg clk;
reg pulse;
wire q;

toggle uut(
    .clk(clk),
    .pulse(pulse),
    .q(q)
);

// Clock generation
initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

// Stimulus
initial begin
    pulse = 1'b0;

    #10;
    pulse = 1'b1;

    #40;
    pulse = 1'b0;

    #20;

    $finish;
end

// Display output
initial begin
    $monitor("Time=%0t  clk=%b  pulse=%b  q=%b",
              $time, clk, pulse, q);
end

endmodule