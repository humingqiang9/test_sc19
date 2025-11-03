// Testbench for D-FlipFlop
module d_flipflop_tb;

// Inputs
reg clk;
reg reset;
reg d;

// Outputs
wire q;
wire q_bar;

// Instantiate the D-FlipFlop module
d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk; // 10 time units period
end

// Test sequence
initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input values
    #10 d = 1;
    #20 d = 0;
    #20 d = 1;
    #20 d = 0;
    
    // Test reset again
    #10 reset = 1;
    #10 reset = 0;
    #20 d = 1;
    
    // Finish simulation
    #30 $finish;
end

// Monitor outputs
initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", 
             $time, reset, d, q, q_bar);
end

endmodule