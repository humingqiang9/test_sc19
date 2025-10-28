# Import the macro from the other file
defmodule CompileInfoMacro do
  # We'll include the macro code directly in this test file to avoid loading issues
end

# Re-define the macro code directly in this file
Code.eval_file("compile_info_macro_fixed.ex")

# Execute macro immediately to test
require CompileInfoMacro
CompileInfoMacro.print_compile_info("This is a direct macro call test")

# Usage example
defmodule TestModule do
  use CompileInfoMacro
  
  def test_function do
    print_compile_info("This is compile info for test function")
    :ok
  end
  
  def another_function do
    print_compile_info("This is compile info for another function")
    :ok
  end
end