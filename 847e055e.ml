(* OCaml数学模块 *)
module Math = struct
  (* 基本运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 幂运算和根运算 *)
  let power x y = x ** y
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  let atan2 y x = atan2 y x

  (* 对数和指数 *)
  let exp x = exp x
  let log x = log x  (* 自然对数 *)
  let log10 x = log10 x
  let log_base base x = log x /. log base

  (* 取整函数 *)
  let floor x = floor x
  let ceil x = ceil x
  let round x = 
    if x >= 0.0 then 
      floor (x +. 0.5) 
    else 
      ceil (x -. 0.5)

  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x

  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 常数 *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536

  (* 角度转换 *)
  let degrees_to_radians deg = deg *. pi /. 180.0
  let radians_to_degrees rad = rad *. 180.0 /. pi

  (* 阶乘 *)
  let factorial n =
    if n < 0 then 
      failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 模运算 *)
  let modulo x y = 
    if y = 0.0 then 
      failwith "Modulo by zero"
    else 
      x -. (floor (x /. y)) *. y
end