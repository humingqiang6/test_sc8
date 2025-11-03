# 网络数据获取器

这个Dart程序演示了如何异步获取网络数据并将其保存到随机命名的.dart文件中。

## 功能

- 使用`http`包异步获取网络数据
- 生成随机文件名（格式：data_XXXXX.dart）
- 将获取的数据保存到.dart文件中
- 提供解析数据的便捷方法

## 文件结构

- `network_data_fetcher.dart` - 主程序文件
- `pubspec.yaml` - 项目依赖配置文件

## 安装和运行

1. 确保您已安装Dart SDK
2. 在项目目录中运行以下命令来获取依赖：
   ```bash
   dart pub get
   ```
3. 运行程序：
   ```bash
   dart network_data_fetcher.dart
   ```

## 代码说明

主函数 `fetchNetworkDataAndSave()` 执行以下操作：

1. 向 `https://jsonplaceholder.typicode.com/posts/1` 发送HTTP GET请求
2. 检查响应状态码
3. 生成随机文件名
4. 将网络数据保存到新创建的.dart文件中
5. 返回文件路径

生成的.dart文件包含：
- 原始网络数据作为字符串常量
- 解析数据的便捷方法

## 依赖

项目依赖于 `http` 包，版本为 `^0.13.5`。

## 示例输出

程序会创建类似以下名称的文件：
- `data_12345.dart`
- `data_67890.dart`

这些文件包含从网络API获取的数据。