import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String prefix = ''}) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发送HTTP GET请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName(prefix: prefix);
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

/// 获取多个URL的数据并保存
Future<List<String>> fetchMultipleUrls(List<String> urls) async {
  List<String> savedFiles = [];
  
  for (int i = 0; i < urls.length; i++) {
    try {
      String url = urls[i];
      print('\n--- 处理第 ${i+1} 个URL ---');
      String fileName = await fetchAndSaveNetworkData(url, prefix: 'api_${i+1}_');
      savedFiles.add(fileName);
    } catch (e) {
      print('处理URL ${urls[i]} 时出错: $e');
    }
  }
  
  return savedFiles;
}

/// 生成随机.dart文件名，可选前缀
String _generateRandomFileName({String prefix = ''}) {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8位随机字符
  String randomString = String.fromCharCodes(
    Iterable.generate(8, (_) => chars.codeUnitAt(random.nextInt(chars.length)))
  );
  
  return '${prefix}${randomString}_data.dart';
}

/// 示例使用函数
Future<void> exampleUsage() async {
  try {
    // 示例1：获取单个API数据
    print('=== 示例1：获取单个API数据 ===');
    String url = 'https://httpbin.org/json';
    String savedFilePath = await fetchAndSaveNetworkData(url, prefix: 'single_');
    
    print('文件已保存在: $savedFilePath');
    
    // 验证文件是否创建成功
    File file = File(savedFilePath);
    if (await file.exists()) {
      print('验证: 文件确实已创建');
      print('文件大小: ${await file.length()} 字节');
    }
    
    // 示例2：获取多个API数据
    print('\n=== 示例2：获取多个API数据 ===');
    List<String> urls = [
      'https://httpbin.org/headers',
      'https://httpbin.org/user-agent',
      'https://httpbin.org/ip'
    ];
    
    List<String> savedFiles = await fetchMultipleUrls(urls);
    print('\n所有文件已保存:');
    for (String filePath in savedFiles) {
      File file = File(filePath);
      print('- $filePath (${await file.length()} 字节)');
    }
    
  } catch (e) {
    print('示例执行失败: $e');
  }
}

void main() async {
  print('开始执行高级网络数据获取和保存...');
  await exampleUsage();
  print('\n程序执行完成');
}