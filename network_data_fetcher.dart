import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchNetworkDataAndSave() async {
  try {
    // 使用http包进行网络请求
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts/1')
    );
    
    if (response.statusCode != 200) {
      throw Exception('HTTP request failed with status: ${response.statusCode}');
    }
    
    final responseBody = response.body;
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(100000)}.dart';
    final filePath = '/workspace/$randomFileName';
    
    // 创建.dart文件并写入数据
    final file = File(filePath);
    await file.writeAsString('''
// Generated file: $randomFileName
// Fetched from: https://jsonplaceholder.typicode.com/posts/1

const networkData = r"""$responseBody""";

// You can parse this data as needed
Map<String, dynamic> get parsedData => jsonDecode(networkData);

''');
    
    print('数据已保存到文件: $randomFileName');
    return filePath;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 使用http包的替代实现（需要添加http依赖）
Future<String> fetchNetworkDataWithHttpPackage() async {
  try {
    // 注意：这需要在pubspec.yaml中添加 http: ^0.13.5 依赖
    // import 'package:http/http.dart' as http;
    
    // final response = await http.get(
    //   Uri.parse('https://jsonplaceholder.typicode.com/posts/1')
    // );
    // 
    // if (response.statusCode != 200) {
    //   throw Exception('HTTP request failed with status: ${response.statusCode}');
    // }
    // 
    // final responseBody = response.body;
    
    // 为了演示目的，我们使用硬编码的示例数据
    final responseBody = '{"userId": 1, "id": 1, "title": "Sample Post", "body": "This is a sample post body"}';
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(100000)}.dart';
    final filePath = '/workspace/$randomFileName';
    
    // 创建.dart文件并写入数据
    final file = File(filePath);
    await file.writeAsString('''
// Generated file: $randomFileName

const networkData = r"""$responseBody""";

// Parsed data
Map<String, dynamic> get parsedData => jsonDecode(networkData);

''');
    
    print('数据已保存到文件: $randomFileName');
    return filePath;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

void main() async {
  print('开始获取网络数据...');
  
  try {
    final filePath = await fetchNetworkDataAndSave();
    print('成功保存数据到: $filePath');
  } catch (e) {
    print('操作失败: $e');
  }
}