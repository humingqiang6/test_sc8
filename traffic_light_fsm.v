// 交通灯控制器 Verilog 状态机实现
// 控制红绿黄三种颜色的交通灯，模拟十字路口交通灯系统

module traffic_light_fsm(
    input wire clk,          // 系统时钟
    input wire reset,        // 复位信号
    output reg [2:0] ns_light,  // 南北方向灯 (bit2:红, bit1:黄, bit0:绿)
    output reg [2:0] ew_light   // 东西方向灯 (bit2:红, bit1:黄, bit0:绿)
);

    // 定义状态
    typedef enum reg [2:0] {
        NS_GREEN  = 3'b000,  // 南北方向绿灯
        NS_YELLOW = 3'b001,  // 南北方向黄灯
        EW_RED    = 3'b010,  // 东西方向红灯（过渡状态）
        EW_GREEN  = 3'b011,  // 东西方向绿灯
        EW_YELLOW = 3'b100,  // 东西方向黄灯
        NS_RED    = 3'b101   // 南北方向红灯（过渡状态）
    } state_t;
    
    state_t current_state, next_state;
    
    // 计数器用于控制灯的持续时间
    reg [23:0] counter;  // 假设时钟为50MHz，计数器可以实现约3秒的计时
    parameter NS_GREEN_TIME = 25000000;   // 南北绿灯持续时间 (约0.5秒 * 50M)
    parameter NS_YELLOW_TIME = 5000000;  // 南北黄灯持续时间 (约0.1秒 * 50M)
    parameter EW_GREEN_TIME = 25000000;  // 东西绿灯持续时间 (约0.5秒 * 50M)
    parameter EW_YELLOW_TIME = 5000000;  // 东西黄灯持续时间 (约0.1秒 * 50M)
    
    // 状态寄存器
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 0;
        end else begin
            if (counter == 0) begin
                current_state <= next_state;
                case(next_state)
                    NS_GREEN:  counter <= NS_GREEN_TIME;
                    NS_YELLOW: counter <= NS_YELLOW_TIME;
                    EW_GREEN:  counter <= EW_GREEN_TIME;
                    EW_YELLOW: counter <= EW_YELLOW_TIME;
                    default:   counter <= 1000000; // 默认较短时间
                endcase
            end else begin
                counter <= counter - 1;
            end
        end
    end
    
    // 确定下一个状态
    always @(*) begin
        case(current_state)
            NS_GREEN:  next_state = (counter == 0) ? NS_YELLOW : NS_GREEN;
            NS_YELLOW: next_state = (counter == 0) ? EW_GREEN : NS_YELLOW;
            EW_GREEN:  next_state = (counter == 0) ? EW_YELLOW : EW_GREEN;
            EW_YELLOW: next_state = (counter == 0) ? NS_GREEN : EW_YELLOW;
            default:   next_state = NS_GREEN;
        endcase
    end
    
    // 输出逻辑 - 根据当前状态设置灯
    always @(*) begin
        case(current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // 南北方向绿灯
                ew_light = 3'b100;  // 东西方向红灯
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // 南北方向黄灯
                ew_light = 3'b100;  // 东西方向红灯
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // 南北方向红灯
                ew_light = 3'b001;  // 东西方向绿灯
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // 南北方向红灯
                ew_light = 3'b010;  // 东西方向黄灯
            end
            default: begin
                ns_light = 3'b100;  // 默认南北方向红灯
                ew_light = 3'b100;  // 默认东西方向红灯
            end
        endcase
    end
    
endmodule

// 测试模块
module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // 生成时钟
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 50MHz时钟周期
    end
    
    // 初始化和测试
    initial begin
        reset = 1;
        #100;
        reset = 0;
        
        // 运行足够长的时间来观察状态变化
        #100000000;
        
        $finish;
    end
    
    // 监控输出
    initial begin
        $monitor("Time: %0t ns, NS Light: %b, EW Light: %b, State: %s", 
                 $time, ns_light, ew_light, 
                 (uut.current_state == uut.NS_GREEN) ? "NS_GREEN" :
                 (uut.current_state == uut.NS_YELLOW) ? "NS_YELLOW" :
                 (uut.current_state == uut.EW_GREEN) ? "EW_GREEN" :
                 (uut.current_state == uut.EW_YELLOW) ? "EW_YELLOW" : "UNKNOWN");
    end
endmodule