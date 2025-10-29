# 网络数据获取与保存程序

此Dart程序包含一个异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 功能

- `fetchAndSaveNetworkData(url, {directory})`: 异步获取指定URL的数据并保存到随机命名的.dart文件中
- 使用http包进行网络请求
- 生成随机文件名以避免冲突
- 支持自定义保存目录

## 文件说明

- `network_data_fetcher.dart`: 主程序文件，包含异步网络请求和文件保存功能
- `pubspec.yaml`: 项目配置文件，定义了依赖项

## 使用方法

1. 确保已安装Dart SDK
2. 获取依赖包：
   ```bash
   dart pub get
   ```
3. 运行程序：
   ```bash
   dart network_data_fetcher.dart
   ```

## 代码说明

主要函数 `fetchAndSaveNetworkData` 执行以下步骤：
1. 发起HTTP GET请求获取数据
2. 检查响应状态码
3. 生成随机文件名（格式：data_[随机数].dart）
4. 将获取的数据保存到文件
5. 返回保存文件的路径

该函数是完全异步的，使用Future和async/await语法处理网络请求和文件操作。