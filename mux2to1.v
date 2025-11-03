// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire A,     // Entrada 0
    input wire B,     // Entrada 1
    input wire SEL,   // Seleccionador
    output wire Y     // Salida
);

    // Asignación de salida basada en la selección
    assign Y = SEL ? B : A;

endmodule