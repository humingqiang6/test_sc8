// Тестовая плата для D-триггера
`timescale 1ns/1ps

module dff_testbench;

    // Объявление сигналов
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;

    // Инстанс D-триггера (предполагаем, что модуль называется d_flipflop)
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

    // Основной процесс тестирования
    initial begin
        // Инициализация сигналов
        reset = 1;
        d = 0;
        
        // Сброс
        #10;
        reset = 0;
        
        // Тестирование различных комбинаций
        #10;
        d = 1;
        #10;
        d = 0;
        #10;
        d = 1;
        #10;
        reset = 1;
        #10;
        reset = 0;
        #10;
        d = 0;
        #10;
        
        // Завершение симуляции
        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule