defmodule CompilerInfoMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info(message) do
    # 获取当前时间戳作为随机部分
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时打印信息
    IO.puts("编译时信息: #{inspect(message)}")
    IO.puts("信息将被保存到文件: #{filename}")

    # 准备要写入文件的内容
    file_content = """
    # 编译时生成的文件
    # 生成时间: #{DateTime.utc_now() |> DateTime.to_string()}
    # 编译时信息: #{inspect(message)}

    defmodule CompileInfo do
      def get_info, do: #{inspect(message)}
    end
    """

    # 将信息写入随机命名的文件
    File.write(filename, file_content)
    IO.puts("信息已保存到: #{filename}")

    # 返回宏的AST
    quote do
      unquote(message)
    end
  end

  # 一个更高级的宏，可以记录更多编译时信息
  defmacro log_compilation_details(message) do
    # 获取当前时间戳和随机数
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compilation_log_#{timestamp}_#{random_suffix}.ex"

    # 获取一些编译时信息
    module_name = __CALLER__.module
    file_name = __CALLER__.file
    line_number = __CALLER__.line

    # 打印编译时信息
    compilation_info = %{
      message: message,
      module: module_name,
      file: file_name,
      line: line_number,
      timestamp: DateTime.utc_now() |> DateTime.to_string()
    }

    IO.puts("编译时详细信息:")
    IO.inspect(compilation_info)

    # 准备文件内容
    file_content = """
    # 编译时生成的详细日志文件
    # 生成时间: #{compilation_info.timestamp}
    # 源文件: #{compilation_info.file}
    # 模块: #{inspect(compilation_info.module)}
    # 行号: #{compilation_info.line}
    # 消息: #{inspect(compilation_info.message)}

    defmodule CompilationLog do
      @compilation_info unquote(Macro.escape(compilation_info))

      def get_compilation_info, do: @compilation_info
      
      def get_message, do: unquote(inspect(message))
    end
    """

    # 写入文件
    File.write(filename, file_content)
    IO.puts("详细编译信息已保存到: #{filename}")

    # 返回宏的AST
    quote do
      unquote(message)
    end
  end
end