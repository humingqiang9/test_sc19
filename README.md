# Kotlin协程网络请求示例

本项目演示如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 文件说明

- `NetworkRequestExample.kt`: 主要的Kotlin代码文件，包含使用协程发起网络请求的逻辑
- `build.gradle.kts`: Gradle构建文件
- `settings.gradle.kts`: Gradle设置文件

## 项目结构

```kotlin
// NetworkRequestExample.kt
import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

// 使用HttpClient发起实际的网络请求
suspend fun fetchNetworkData(): String {
    return withContext(Dispatchers.IO) {
        try {
            val client = HttpClient.newHttpClient()
            val request = HttpRequest.newBuilder()
                .uri(URI("https://httpbin.org/get"))
                .timeout(Duration.ofSeconds(10))
                .header("Accept", "application/json")
                .GET()
                .build()
            
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            response.body()
        } catch (e: Exception) {
            // 如果网络请求失败，返回错误信息
            """{"error": "${'$'}{e.message}", "status": "failed"}"""
        }
    }
}

// 将数据保存到随机命名的.kt文件中
fun saveToRandomKtFile(content: String): String {
    val randomFileName = "GeneratedFile_${'$'}{UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("数据已保存到文件: ${'$'}randomFileName")
    
    return randomFileName
}

// 主函数
fun main() = runBlocking {
    println("开始发起网络请求...")
    
    try {
        // 发起网络请求
        val networkResponse = fetchNetworkData()
        
        // 创建包含网络响应的Kotlin代码
        val ktFileContent = """
            // 随机生成的Kotlin文件
            // 生成时间: ${'$'}{Date()}
            
            object NetworkResponse {
                const val response = "${'$'}{networkResponse.replace("\"", "\\\"").replace("\n", "\\n")}"
                
                fun getResponse(): String {
                    return response
                }
            }
            
            fun main() {
                println("网络响应数据:")
                println(NetworkResponse.getResponse())
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        val fileName = saveToRandomKtFile(ktFileContent)
        
        println("任务完成！文件 ${'$'}fileName 已创建。")
        
    } catch (e: Exception) {
        println("发生错误: ${'$'}{e.message}")
    }
}
```

## 构建和运行

要构建和运行此项目，您需要：

1. 安装JDK 11或更高版本
2. 安装Kotlin
3. 使用以下命令构建项目：

```bash
# 如果使用Gradle
./gradlew build

# 如果使用Kotlin编译器
kotlinc NetworkRequestExample.kt -include-runtime -d NetworkRequestExample.jar
java -jar NetworkRequestExample.jar
```

## 依赖项

此项目使用了以下依赖项：
- Kotlin协程库 (`kotlinx-coroutines-core`)
- Java 11+ 的HttpClient库（标准库的一部分）

## 功能说明

1. 使用Kotlin协程发起网络请求
2. 使用`withContext(Dispatchers.IO)`确保网络请求在IO线程中执行
3. 将网络请求的结果保存到随机命名的.kt文件中
4. 包含错误处理机制

## 输出

程序运行后会生成一个随机命名的.kt文件（如`GeneratedFile_a1b2c3d4-e5f6-7890-1234-567890abcdef.kt`），其中包含从网络请求获取的数据。