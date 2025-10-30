# Ansible Variables to Random Filename

This project demonstrates how to define variables in an Ansible playbook and save them to a file with a random name.

## Ansible Playbook

The Ansible playbook (`playbook.yml`):

1. Defines several variables of different types (string, integer, list, dictionary)
2. Generates a random filename using the `random` filter
3. Saves the variables to a file with the random name in `/tmp/`
4. Confirms the file was created and displays the content

## Running the playbook

```bash
ansible-playbook playbook.yml
```

The playbook will create a file with a name like `/tmp/ansible_random_file_XXXXX.txt` where XXXXX is a random number.

# Elixir 宏示例：编译时信息收集器

这个项目演示了如何定义一个Elixir宏来收集编译时信息并将其保存到随机命名的.ex文件中。

## 代码结构

- `macro_example.ex` - 包含宏定义和使用示例的主文件
- 随机命名的.ex文件（例如 `e00f3207ae4ca759ac3bce48fdc21f1d.ex`）- 保存编译时信息的文件

## 宏功能

`CompileTimeInfo.print_and_save_compile_info/0` 宏执行以下操作：

1. 收集编译时信息：
   - 模块名称
   - 文件路径
   - 行号
   - 时间戳
   - 节点名称

2. 生成随机文件名（使用加密安全的随机数）

3. 将信息保存到随机命名的.ex文件中

4. 在编译时打印信息

## 使用方法

```elixir
defmodule CompileTimeInfo do
  defmacro print_and_save_compile_info do
    # 获取编译时信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_string()
    
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
    filename = "/workspace/#{random_name}.ex"
    
    # 要保存的信息
    info = %{
      module: module,
      file: file,
      line: line,
      timestamp: timestamp,
      node: Node.self()
    }
    
    # 将信息保存到文件
    File.write!(filename, inspect(info, pretty: true))
    
    # 在编译时打印信息
    IO.puts("Compile-time info saved to: #{filename}")
    IO.inspect(info)
    
    quote do
      unquote(Macro.escape(info))
    end
  end
end
```

## 运行示例

运行 `elixir macro_example.ex` 将会：
1. 编译并执行宏
2. 生成一个包含编译时信息的随机命名文件
3. 在控制台输出编译时信息

## 结果

- 控制台输出显示保存的文件路径和编译时信息
- 生成的文件包含格式化的信息映射