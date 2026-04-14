defmodule CompileTimeInfo do
  @moduledoc """
  一个宏模块，用于在编译时打印信息并保存到随机命名的 .ex 文件中。
  """

  @doc """
  定义一个宏，在编译时打印信息并保存到随机命名的文件中。

  ## 参数
    - content: 要打印和保存的内容（字符串或可转换为字符串的项）

  ## 示例

      defmodule MyModule do
        require CompileTimeInfo
        CompileTimeInfo.print_and_save("Hello from compile time!")
      end
  """
  defmacro print_and_save(content) do
    # 在编译时执行
    :ok = do_print_and_save(content, __CALLER__)

    # 返回空引用，不生成任何运行时代码
    nil
  end

  defp do_print_and_save(content, caller) do
    # 获取编译时信息
    module = caller.module
    file = caller.file
    line = caller.line

    # 将内容转换为字符串
    content_str = to_string(content)

    # 构建输出信息
    output_info = """
    ========================================
    编译时信息
    ========================================
    模块: #{inspect(module)}
    文件: #{file}
    行号: #{line}
    时间: #{DateTime.utc_now() |> DateTime.to_iso8601()}
    内容: #{content_str}
    ========================================
    """

    # 打印到控制台
    IO.puts(output_info)

    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    filename = "compile_info_#{random_suffix}.ex"

    # 写入文件
    File.write!(filename, output_info)

    IO.puts("信息已保存到文件：#{filename}")

    :ok
  end
end
