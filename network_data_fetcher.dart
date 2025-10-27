import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发送HTTP GET请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '/workspace/$randomFileName';
      
      // 将数据写入随机命名的.dart文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已成功保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8位随机字符
  String randomString = String.fromCharCodes(
    Iterable.generate(8, (_) => chars.codeUnitAt(random.nextInt(chars.length)))
  );
  
  return '${randomString}_data.dart';
}

/// 示例使用函数
Future<void> exampleUsage() async {
  try {
    // 示例：获取一个公共API的数据
    String url = 'https://httpbin.org/get?test=data';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    
    print('文件已保存在: $savedFilePath');
    
    // 验证文件是否创建成功
    File file = File(savedFilePath);
    if (await file.exists()) {
      print('验证: 文件确实已创建');
      print('文件大小: ${await file.length()} 字节');
      
      // 读取并显示部分内容以验证
      String content = await file.readAsString();
      print('文件内容预览 (前200个字符):');
      print(content.length > 200 ? content.substring(0, 200) + '...' : content);
    }
  } catch (e) {
    print('示例执行失败: $e');
  }
}

void main() async {
  print('开始执行网络数据获取和保存...');
  await exampleUsage();
  print('程序执行完成');
}