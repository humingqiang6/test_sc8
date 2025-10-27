// Тестовая плата для D-триггера
`timescale 1ns/1ps

module testbench_d_flipflop;
    
    // Объявление сигналов
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;
    
    // Инстанс модуля для тестирования
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );
    
    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Тактовый сигнал с периодом 10 нс
    end
    
    // Тестирование
    initial begin
        // Инициализация сигналов
        reset = 1;
        d = 0;
        
        // Сброс
        #15;
        reset = 0;
        
        // Подача различных значений на вход D
        #10 d = 1;
        #20 d = 0;
        #20 d = 1;
        #20 d = 0;
        
        // Сброс в середине теста
        #15 reset = 1;
        #10 reset = 0;
        
        // Еще несколько тестовых значений
        #10 d = 1;
        #20 d = 0;
        
        // Завершение симуляции
        #30 $finish;
    end
    
    // Отслеживание сигналов
    initial begin
        $monitor("Time: %0t ns, CLK: %b, RESET: %b, D: %b, Q: %b, Q_BAR: %b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule