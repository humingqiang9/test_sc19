(* OCaml模块：数学函数封装 *)
module MathFunctions = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y
  
  (* 幂运算 *)
  let power base exponent = base ** exponent
  
  (* 开方运算 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x
  
  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x
  
  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y
  
  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  
  (* 对数函数 *)
  let log x = 
    if x <= 0.0 then 
      failwith "Logarithm of non-positive number"
    else 
      log x
  
  let log10 x = 
    if x <= 0.0 then 
      failwith "Logarithm of non-positive number"
    else 
      log10 x
  
  (* 指数函数 *)
  let exp x = exp x
  
  (* 阶乘函数 *)
  let factorial n =
    if n < 0 then
      failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 圆周率 *)
  let pi = 3.14159265358979323846

  (* 计算圆的面积 *)
  let circle_area radius = pi *. radius *. radius

  (* 计算圆的周长 *)
  let circle_circumference radius = 2.0 *. pi *. radius

  (* 计算矩形面积 *)
  let rectangle_area length width = length *. width

  (* 计算三角形面积（使用海伦公式）*)
  let triangle_area a b c =
    let s = (a +. b +. c) /. 2.0 in
    let area_squared = s *. (s -. a) *. (s -. b) *. (s -. c) in
    if area_squared < 0.0 then
      failwith "Invalid triangle sides"
    else
      sqrt area_squared
end

(* 使用示例 *)
let () =
  Printf.printf "OCaml数学函数模块已加载\n";
  Printf.printf "2 + 3 = %f\n" (MathFunctions.add 2.0 3.0);
  Printf.printf "5 - 2 = %f\n" (MathFunctions.subtract 5.0 2.0);
  Printf.printf "3 * 4 = %f\n" (MathFunctions.multiply 3.0 4.0);
  Printf.printf "10 / 2 = %f\n" (MathFunctions.divide 10.0 2.0);
  Printf.printf "2^3 = %f\n" (MathFunctions.power 2.0 3.0);
  Printf.printf "sqrt(16) = %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "abs(-5) = %f\n" (MathFunctions.abs (-5.0));
  Printf.printf "sin(pi/2) = %f\n" (MathFunctions.sin (MathFunctions.pi /. 2.0));
  Printf.printf "圆的面积 (半径=5): %f\n" (MathFunctions.circle_area 5.0);
  ()