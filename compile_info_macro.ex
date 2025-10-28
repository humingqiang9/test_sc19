defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    # 获取编译时信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module
    function = elem(__CALLER__.function || {:undefined, 0}, 0)
    
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_iso8601()
    
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    filename = "compile_info_#{random_suffix}.ex"
    
    # 直接在quote块中处理文件写入和信息打印
    quote do
      # 准备编译信息
      info = %{
        message: unquote(message),
        file: unquote(file),
        line: unquote(line),
        module: unquote(module),
        function: unquote(function),
        timestamp: unquote(timestamp),
        node: unquote(Node.self())
      }
      
      # 格式化编译信息
      formatted_info = """
      # 编译时信息
      # 消息: \#{info.message}
      # 文件: \#{info.file}
      # 行号: \#{info.line}
      # 模块: \#{info.module}
      # 函数: \#{info.function}
      # 时间戳: \#{info.timestamp}
      # 节点: \#{info.node}
      
      # 此文件由CompileInfoMacro在编译时生成
      """
      
      # 将信息保存到随机命名的文件
      File.write!(unquote(filename), formatted_info)
      
      # 打印信息到控制台
      IO.puts("=== 编译时信息 ===")
      IO.puts("消息: \#{info.message}")
      IO.puts("文件: \#{info.file}")
      IO.puts("行号: \#{info.line}")
      IO.puts("模块: \#{info.module}")
      IO.puts("函数: \#{info.function}")
      IO.puts("时间戳: \#{info.timestamp}")
      IO.puts("节点: \#{info.node}")
      IO.puts("保存到文件: \#{unquote(filename)}")
      IO.puts("==================")
    end
  end
  
  defp format_compile_info(info) do
    """
    # 编译时信息
    # 消息: #{info.message}
    # 文件: #{info.file}
    # 行号: #{info.line}
    # 模块: #{info.module}
    # 函数: #{info.function}
    # 时间戳: #{info.timestamp}
    # 节点: #{info.node}
    
    # 此文件由CompileInfoMacro在编译时生成
    """
  end
end

# 使用示例
defmodule TestModule do
  use CompileInfoMacro
  
  def test_function do
    print_compile_info("这是测试函数的编译信息")
    :ok
  end
  
  def another_function do
    print_compile_info("这是另一个函数的编译信息")
    :ok
  end
end