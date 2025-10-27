(* OCaml模块封装数学函数 *)
module Math = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y
  
  (* 幂运算 *)
  let power base exp = base ** exp
  
  (* 开方运算 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x
  
  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x
  
  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y
  
  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  let atan2 y x = atan2 y x
  
  (* 对数函数 *)
  let log x = log x  (* 自然对数 *)
  let log10 x = log10 x  (* 以10为底的对数 *)
  let exp x = exp x  (* 指数函数 *)
  
  (* 常数 *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536
  
  (* 角度转换 *)
  let degrees_to_radians deg = deg *. pi /. 180.0
  let radians_to_degrees rad = rad *. 180.0 /. pi
  
  (* 阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n
  
  (* 取模运算 *)
  let modulo x y = 
    if y = 0.0 then failwith "Modulo by zero"
    else x -. (floor (x /. y)) *. y
end

(* 示例用法 *)
let () =
  Printf.printf "Math module loaded\n";
  Printf.printf "PI = %f\n" Math.pi;
  Printf.printf "E = %f\n" Math.e;
  Printf.printf "sin(PI/2) = %f\n" (Math.sin (Math.pi /. 2.0));
  Printf.printf "sqrt(16) = %f\n" (Math.sqrt 16.0);
  Printf.printf "2^3 = %f\n" (Math.power 2.0 3.0);
  Printf.printf "5! = %d\n" (Math.factorial 5)