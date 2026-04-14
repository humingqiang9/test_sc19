(* Tipo algebraico para representar formas geométricas *)

type forma =
  | Circulo of float           (* Radio del círculo *)
  | Rectangulo of float * float  (* Ancho y alto del rectángulo *)
  | Triangulo of float * float * float  (* Lados del triángulo *)
  | Cuadrado of float          (* Lado del cuadrado *)

(* Función para calcular el área de una forma *)
let area (f : forma) : float =
  match f with
  | Circulo r -> 3.14159265359 *. r *. r
  | Rectangulo (a, b) -> a *. b
  | Triangulo (a, b, c) ->
      let s = (a +. b +. c) /. 2.0 in
      sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
  | Cuadrado l -> l *. l

(* Función para calcular el perímetro de una forma *)
let perimetro (f : forma) : float =
  match f with
  | Circulo r -> 2.0 *. 3.14159265359 *. r
  | Rectangulo (a, b) -> 2.0 *. (a +. b)
  | Triangulo (a, b, c) -> a +. b +. c
  | Cuadrado l -> 4.0 *. l

(* Ejemplos de uso *)
let () =
  let c = Circulo 5.0 in
  let r = Rectangulo (4.0, 6.0) in
  let t = Triangulo (3.0, 4.0, 5.0) in
  let q = Cuadrado 7.0 in
  
  Printf.printf "Círculo (radio=5): Área=%.2f, Perímetro=%.2f\n" (area c) (perimetro c);
  Printf.printf "Rectángulo (4x6): Área=%.2f, Perímetro=%.2f\n" (area r) (perimetro r);
  Printf.printf "Triángulo (3-4-5): Área=%.2f, Perímetro=%.2f\n" (area t) (perimetro t);
  Printf.printf "Cuadrado (lado=7): Área=%.2f, Perímetro=%.2f\n" (area q) (perimetro q)
