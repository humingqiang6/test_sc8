(* Define an algebraic data type for shapes *)
type shape = 
  | Circle of float          (* radius *)
  | Rectangle of float * float (* width * height *)
  | Triangle of float * float * float (* base * height * side *)
  | Square of float          (* side length *)

(* Example functions to work with shapes *)
let area = function
  | Circle r -> 3.14159 *. r *. r
  | Rectangle (w, h) -> w *. h
  | Triangle (b, h, _) -> 0.5 *. b *. h
  | Square s -> s *. s

let perimeter = function
  | Circle r -> 2.0 *. 3.14159 *. r
  | Rectangle (w, h) -> 2.0 *. (w +. h)
  | Triangle (a, b, c) -> a +. b +. c
  | Square s -> 4.0 *. s