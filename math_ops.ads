-- Ada package specification for mathematical operations
package Math_Ops is
   -- Function to add two numbers
   function Add(A, B : Integer) return Integer;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Integer) return Integer;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Integer) return Integer;
   
   -- Function to divide two numbers (with check for division by zero)
   function Divide(A, B : Integer) return Float;
   
   -- Function to calculate power of a number
   function Power(Base : Integer; Exponent : Natural) return Integer;
   
   -- Function to calculate factorial
   function Factorial(N : Natural) return Natural;
end Math_Ops;