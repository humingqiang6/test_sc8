import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用 http 包发起网络请求
    http.Response response = await http.get(Uri.parse(url));
    
    // 检查响应状态
    if (response.statusCode == 200) {
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('网络数据已保存到: $randomFileName');
      
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 使用 dart:io 中的 HttpClient 获取网络数据（更原生的方式）
Future<String> fetchWithHttpClient(String url) async {
  try {
    var httpClient = HttpClient();
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    
    // 检查状态码
    if (response.statusCode == 200) {
      var responseBody = await response.transform(utf8.decoder).join();
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('网络数据已保存到: $randomFileName');
      
      // 关闭 HTTP 客户端
      httpClient.close();
      
      return randomFileName;
    } else {
      throw HttpException('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成10个随机字符作为文件名
  for (int i = 0; i < 10; i++) {
    int randomCharCode = random.nextInt(26) + 97; // 97是'a'的ASCII码
    randomString += String.fromCharCode(randomCharCode);
  }
  
  return '${randomString}_data.dart';
}

/// 使用示例
void main() async {
  try {
    // 示例：获取一个公开API的数据并保存
    String fileName = await fetchWithHttpClient('https://jsonplaceholder.typicode.com/posts/1');
    print('成功保存到文件: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
}