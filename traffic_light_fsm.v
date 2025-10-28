// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with red, yellow, and green lights
// The state transitions are: Red -> Green -> Yellow -> Red (repeating)

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Reset signal (active high)
    input wire pedestrian,    // Pedestrian button (optional feature)
    output reg [2:0] lights   // 3-bit output: [2] Red, [1] Yellow, [0] Green
);

    // Define states
    parameter RED    = 3'b001;
    parameter GREEN  = 3'b010;
    parameter YELLOW = 3'b100;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling state duration
    reg [23:0] timer;  // 24-bit timer for longer durations
    parameter RED_TIME = 24'd5000000;      // Red light duration (adjust for simulation)
    parameter GREEN_TIME = 24'd3000000;    // Green light duration
    parameter YELLOW_TIME = 24'd1000000;   // Yellow light duration
    
    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED;
            timer <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 24'd0;  // Reset timer when state changes
            end else begin
                timer <= timer + 1;  // Increment timer
            end
        end
    end
    
    // Next state logic - determines next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED: begin
                if (timer >= RED_TIME || pedestrian) begin
                    next_state = GREEN;
                end else begin
                    next_state = RED;
                end
            end
            
            GREEN: begin
                if (timer >= GREEN_TIME) begin
                    next_state = YELLOW;
                end else begin
                    next_state = GREEN;
                end
            end
            
            YELLOW: begin
                if (timer >= YELLOW_TIME) begin
                    next_state = RED;
                end else begin
                    next_state = YELLOW;
                end
            end
            
            default: next_state = RED;  // Safety default
        endcase
    end
    
    // Output logic - maps states to light outputs
    always @(*) begin
        case (current_state)
            RED:    lights = 3'b100;  // Red light on
            GREEN:  lights = 3'b010;  // Green light on
            YELLOW: lights = 3'b001;  // Yellow light on
            default: lights = 3'b100;  // Default to red
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    reg pedestrian;
    wire [2:0] lights;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .pedestrian(pedestrian),
        .lights(lights)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        pedestrian = 0;
        #20;
        reset = 0;
        
        // Wait and observe state changes
        #100000;
        
        // Test pedestrian button
        pedestrian = 1;
        #10000;
        pedestrian = 0;
        
        // Continue observing
        #100000;
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | State: %b | Lights: %b | Timer: %0d", 
                 $time, uut.current_state, lights, uut.timer);
    end
    
endmodule