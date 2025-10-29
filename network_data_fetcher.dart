import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('HTTP request failed with status: ${response.statusCode}');
    }
    
    final responseBody = response.body;
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 确定保存目录
    final saveDirectory = directory ?? Directory.current.path;
    final filePath = '$saveDirectory/$randomFileName';
    
    // 将数据写入文件
    final file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}



/// 示例使用方法
void main() async {
  try {
    // 示例URL - 这里使用一个JSONPlaceholder API作为示例
    final url = 'https://jsonplaceholder.typicode.com/posts/1';
    final filePath = await fetchAndSaveNetworkData(url);
    print('成功获取数据并保存到文件: $filePath');
  } catch (e) {
    print('执行失败: $e');
  }
}