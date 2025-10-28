// Модуль D-триггера
`timescale 1ns / 1ps

module d_flipflop(
  input clk,
  input rst,
  input d,
  output reg q,
  output wire q_bar
);

  // Инвертированный выход
  assign q_bar = ~q;

  // Синхронный D-триггер с асинхронным сбросом
  always @(posedge clk or posedge rst) begin
    if (rst)
      q <= 0;
    else
      q <= d;
  end

endmodule