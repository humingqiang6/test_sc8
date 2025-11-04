(* Definición de un tipo algebraico en OCaml para representar formas geométricas *)
type forma =
  | Circulo of float          (* radio *)
  | Rectangulo of float * float (* ancho y alto *)
  | Triangulo of float * float * float (* tres lados *)
  | Cuadrado of float         (* lado *)

(* Ejemplo de uso *)
let ejemplo = 
  let circ = Circulo 5.0 in
  let rect = Rectangulo (4.0, 6.0) in
  let tri = Triangulo (3.0, 4.0, 5.0) in
  let cuad = Cuadrado 4.0 in
  [circ; rect; tri; cuad]