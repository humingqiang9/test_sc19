-- Test program for Math_Ops package
with Ada.Text_IO; use Ada.Text_IO;
with Math_Ops; use Math_Ops;

procedure Test_Math_Ops is
   Result : Integer;
   F_Result : Float;
begin
   Put_Line("Testing Math_Ops package:");
   
   Result := Add(10, 5);
   Put_Line("10 + 5 = " & Integer'Image(Result));
   
   Result := Subtract(10, 5);
   Put_Line("10 - 5 = " & Integer'Image(Result));
   
   Result := Multiply(10, 5);
   Put_Line("10 * 5 = " & Integer'Image(Result));
   
   F_Result := Divide(10, 3);
   Put_Line("10 / 3 = " & Float'Image(F_Result));
   
   Result := Power(2, 8);
   Put_Line("2 ^ 8 = " & Integer'Image(Result));
   
   Result := Factorial(5);
   Put_Line("5! = " & Integer'Image(Result));
   
   Put_Line("Tests completed successfully!");
end Test_Math_Ops;