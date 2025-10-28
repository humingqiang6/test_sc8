defmodule Example do
  # 引入宏定义模块
  require CompilerInfoMacro

  # 使用宏打印编译时信息并保存到随机命名的文件
  CompilerInfoMacro.print_compile_time_info("Hello from compile time!")

  # 使用更高级的宏记录编译详情
  CompilerInfoMacro.log_compilation_details(%{app: "MyApp", version: "1.0.0", features: [:web, :api]})

  def test_function do
    "This is a runtime function"
  end
end