package body Math_Ops is

   function Add (A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract (A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply (A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide (A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;

   function Power (Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Temp_Base : Integer := Base;
      Temp_Exponent : Natural := Exponent;
   begin
      while Temp_Exponent > 0 loop
         if Temp_Exponent mod 2 = 1 then
            Result := Result * Temp_Base;
         end if;
         Temp_Base := Temp_Base * Temp_Base;
         Temp_Exponent := Temp_Exponent / 2;
      end loop;
      return Result;
   end Power;

   function Factorial (N : Natural) return Integer is
      Result : Integer := 1;
   begin
      for I in 2..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

   function Modulo (A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Modulo by zero";
      end if;
      return A mod B;
   end Modulo;

   function Square_Root (A : Integer) return Float is
      X : Float := Float(A);
      Y : Float := 1.0;
      Tolerance : constant Float := 0.00001;
   begin
      if A < 0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      while (X - Y) > Tolerance or (Y - X) > Tolerance loop
         X := (X + Y) / 2.0;
         Y := Float(A) / X;
      end loop;
      return X;
   end Square_Root;

end Math_Ops;