# C++ 模板交换函数与文件保存

此项目包含一个C++模板函数，用于交换两个变量的值，并将结果保存到随机命名的文件中。

## 功能说明

1. `swap_values<T>(T& a, T& b)` - 泛型模板函数，用于交换两个同类型变量的值
2. `generate_random_filename()` - 生成随机文件名的辅助函数
3. `save_swapped_values_to_file<T>(T& a, T& b, const std::string& prefix)` - 交换值并将结果保存到带前缀的随机命名文件中

## 使用方法

编译：
```bash
g++ -std=c++11 swap_template.cpp -o swap_template
```

运行：
```bash
./swap_template
```

## 输出示例

程序会生成类似以下格式的随机命名文件：
- integers_12345.txt
- floats_67890.txt
- strings_24680.txt

每个文件包含交换后的值：
```
Swapped values:
First value: [new value]
Second value: [new value]
```