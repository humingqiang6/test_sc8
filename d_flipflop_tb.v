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
        forever #5 clk = ~clk;  // 10 time unit period
    end

    // Test sequence
    initial begin
        // Initialize
        $display("Time\tCLK\tD\tQ\tQ_BAR");
        $monitor("%0t\t%b\t%b\t%b\t%b", $time, clk, d, q, q_bar);
        
        // Reset the flip-flop
        reset = 1;
        d = 0;
        #10;
        
        // Release reset and test different inputs
        reset = 0;
        #10;
        
        // Test different input values
        d = 1; #20;
        d = 0; #20;
        d = 1; #20;
        d = 0; #20;
        
        // Test with reset in middle of operation
        reset = 1; #10;
        reset = 0; d = 1; #20;
        
        // Finish simulation
        #20;
        $finish;
    end

endmodule