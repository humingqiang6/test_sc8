-- Ada package for mathematical operations
package Math_Ops is
   -- Function to add two numbers
   function Add(A, B : Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : Float) return Float;
   
   -- Function to calculate power
   function Power(Base, Exponent : Float) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : Float) return Float;
   
   -- Function to get absolute value
   function Absolute_Value(Value : Float) return Float;
end Math_Ops;

-- Package body
package body Math_Ops is
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Abs_Exponent : Integer := Integer(Exponent);
   begin
      if Exponent = 0.0 then
         return 1.0;
      end if;
      
      if Exponent = Float(Abs_Exponent) then
         -- Integer exponent
         if Abs_Exponent >= 0 then
            for I in 1 .. Abs_Exponent loop
               Result := Result * Base;
            end loop;
         else
            -- Negative exponent
            Result := Power(Base, Float(-Abs_Exponent));
            Result := 1.0 / Result;
         end if;
      else
         -- Non-integer exponent: use logarithms (simplified implementation)
         -- This is a basic implementation; a real one would use math libraries
         raise Program_Error with "Non-integer exponents not implemented in this example";
      end if;
      
      return Result;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.0001;
      New_X : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      if Value = 0.0 then
         return 0.0;
      end if;
      
      loop
         New_X := 0.5 * (X + Value / X);  -- Newton's method
         exit when (if New_X > X then New_X - X else X - New_X) < Tolerance;
         X := New_X;
      end loop;
      
      return New_X;
   end Square_Root;
   
   function Absolute_Value(Value : Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;
end Math_Ops;