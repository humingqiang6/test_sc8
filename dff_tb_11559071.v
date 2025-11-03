// Testbench for D-Flip-Flop
`timescale 1ns/1ps

module dff_testbench;

    // D-Flip-Flop inputs and outputs
    reg clk;
    reg rst_n;
    reg d;
    wire q, q_bar;

    // Instantiate the D-Flip-Flop module
    dff uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end

    // Test stimulus
    initial begin
        // Initialize signals
        d = 0;
        rst_n = 0;
        
        // Reset the flip-flop
        #15;
        rst_n = 1;
        
        // Test different input combinations
        #10;
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        d = 0;
        #20;
        
        // Test reset functionality
        rst_n = 0;
        #15;
        rst_n = 1;
        #10;
        
        // More tests
        d = 1;
        #20;
        d = 0;
        #20;
        
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | CLK: %b | RST_N: %b | D: %b | Q: %b | Q_BAR: %b", 
                 $time, clk, rst_n, d, q, q_bar);
    end

endmodule

// Example D-Flip-Flop module (for reference/testing)
module dff (
    input clk,
    input rst_n,
    input d,
    output reg q,
    output wire q_bar
);

    assign q_bar = ~q;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 0;
        else
            q <= d;
    end

endmodule