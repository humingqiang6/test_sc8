defmodule Example do
  require MacroWithCompileTimeInfo

  def test_function do
    MacroWithCompileTimeInfo.print_compile_time_info("这是一个测试消息")
    IO.puts("函数执行完成")
  end

  def another_test do
    MacroWithCompileTimeInfo.print_compile_time_info("另一个测试消息")
    IO.puts("另一个函数执行完成")
  end
end