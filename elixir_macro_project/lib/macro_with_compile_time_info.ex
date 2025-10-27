defmodule MacroWithCompileTimeInfo do
  @moduledoc """
  定义一个宏用于打印编译时信息，并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info(message) do
    # 获取编译时信息
    compile_time_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      timestamp: DateTime.utc_now() |> DateTime.to_string(),
      node: Node.self()
    }

    # 生成随机文件名
    random_filename = 
      :crypto.strong_rand_bytes(10) 
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")

    # 创建包含编译时信息的文件内容
    file_content = """
    # 编译时信息
    # 文件: #{inspect(compile_time_info.file)}
    # 行号: #{compile_time_info.line}
    # 模块: #{inspect(compile_time_info.module)}
    # 函数: #{inspect(compile_time_info.function)}
    # 时间戳: #{compile_time_info.timestamp}
    # 节点: #{inspect(compile_time_info.node)}
    
    # 用户消息: #{inspect(message)}
    
    # 编译时信息数据:
    #{inspect(compile_time_info)}
    """

    # 将信息写入随机命名的文件
    File.write!(random_filename, file_content)
    
    # 打印信息到控制台
    IO.puts("编译时信息已保存到文件: #{random_filename}")
    IO.inspect(compile_time_info)
    IO.puts("用户消息: #{inspect(message)}")
    
    # 返回一个简单的值，因为宏必须返回有效的AST
    quote do
      unquote(message)
    end
  end
end