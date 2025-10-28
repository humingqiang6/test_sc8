// Тестовая плата для D-триггера
`timescale 1ns / 1ps

module dff_testbench();
  
  // Объявление сигналов
  reg clk;
  reg rst;
  reg d;
  wire q;
  wire q_bar;
  
  // Инстанс D-триггера (предполагаем, что модуль называется d_flipflop)
  d_flipflop uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10 нс
  end
  
  // Тестирование
  initial begin
    // Инициализация сигналов
    rst = 1;
    d = 0;
    
    // Сброс
    #10;
    rst = 0;
    
    // Тестовые векторы
    #10;
    d = 1;
    #10;
    d = 0;
    #10;
    d = 1;
    #10;
    d = 0;
    #10;
    
    // Повторный сброс
    rst = 1;
    #10;
    rst = 0;
    
    // Дополнительные тесты
    d = 1;
    #10;
    d = 0;
    #10;
    
    // Завершение
    #20;
    $finish;
  end
  
  // Отслеживание сигналов
  initial begin
    $monitor("Time: %0t | CLK: %b | RST: %b | D: %b | Q: %b | Q_bar: %b", 
             $time, clk, rst, d, q, q_bar);
  end

endmodule