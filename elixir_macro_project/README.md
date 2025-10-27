# Elixir 宏：编译时信息记录器

这个项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 宏功能

`print_compile_time_info/1` 宏的功能：

1. 在编译时捕获当前上下文的信息
2. 将这些信息保存到一个随机命名的.ex文件中
3. 同时在控制台打印这些信息

## 收集的信息包括：

- 文件路径
- 代码行号
- 当前模块
- 当前函数
- 编译时间戳
- 当前节点

## 使用方法

1. 在你的Elixir项目中创建 `lib/macro_with_compile_time_info.ex` 文件，包含以下代码：

```elixir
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
```

2. 在需要使用宏的模块中，按以下方式使用：

```elixir
defmodule Example do
  require MacroWithCompileTimeInfo

  def test_function do
    MacroWithCompileTimeInfo.print_compile_time_info("这是一个测试消息")
    IO.puts("函数执行完成")
  end
end
```

## 安装和运行

1. 确保你已安装Elixir (版本 1.14 或更高)
2. 创建一个新的Mix项目：`mix new my_project`
3. 将宏文件放入 `lib/` 目录
4. 运行 `mix compile` 来编译项目，宏将在编译时执行

## 注意事项

- 宏在编译时执行，因此信息是在代码编译时收集的，而不是运行时
- 随机生成的文件名基于加密安全的随机数生成器
- 生成的文件会包含所有编译时捕获的信息