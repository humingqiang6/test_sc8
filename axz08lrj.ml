(* Função recursiva de cauda para calcular o fatorial de um número *)
let factorial n =
  let rec factorial_tail_recursive acc i =
    if i <= 1 then
      acc
    else
      factorial_tail_recursive (acc * i) (i - 1)
  in
  if n < 0 then
    invalid_arg "factorial: argument must be non-negative"
  else
    factorial_tail_recursive 1 n;;

(* Exemplo de uso *)
let result = factorial 5;;
print_int result;;
print_endline "";;

(* Outra função recursiva de cauda para somar números de 1 a n *)
let sum_to n =
  let rec sum_tail_recursive acc i =
    if i <= 0 then
      acc
    else
      sum_tail_recursive (acc + i) (i - 1)
  in
  if n < 0 then
    invalid_arg "sum_to: argument must be non-negative"
  else
    sum_tail_recursive 0 n;;

(* Exemplo de uso *)
let sum_result = sum_to 10;;
print_int sum_result;;
print_endline "";;