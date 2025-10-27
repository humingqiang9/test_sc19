import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

/**
 * 使用Kotlin协程发起网络请求并保存结果到随机命名的.kt文件的完整示例
 */
class NetworkRequestHandler {
    
    /**
     * 使用协程发起真实的网络请求
     */
    suspend fun fetchFromNetwork(url: String): String = withContext(Dispatchers.IO) {
        try {
            // 创建HttpClient实例
            val client = HttpClient.newHttpClient()
            
            // 创建HttpRequest
            val request = HttpRequest.newBuilder()
                .uri(URI.create(url))
                .timeout(Duration.ofSeconds(10))
                .header("Accept", "application/json")
                .GET()
                .build()
            
            // 发起请求并获取响应
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            
            if (response.statusCode() == 200) {
                response.body()
            } else {
                "Error: HTTP ${response.statusCode()}"
            }
        } catch (e: Exception) {
            "网络请求失败: ${e.message}"
        }
    }
    
    /**
     * 将数据保存到随机命名的.kt文件
     */
    suspend fun saveToRandomKotlinFile(content: String, prefix: String = "network_result_") = withContext(Dispatchers.IO) {
        val randomFileName = "${prefix}${UUID.randomUUID()}.kt"
        val file = File(randomFileName)
        
        val fileContent = """
            /**
             * 由Kotlin协程网络请求程序生成的文件
             * 生成时间: ${System.currentTimeMillis()}
             * 
             * 网络请求响应内容:
             */
            fun getNetworkResponse(): String {
                return \"\"\"$content\"\"\"
            }
            
            fun main() {
                println("网络请求响应: ${"$"}{getNetworkResponse()}")
            }
        """.trimIndent()
        
        file.writeText(fileContent)
        println("数据已保存到: $randomFileName")
        randomFileName
    }
}

/**
 * 主函数演示完整的网络请求和文件保存流程
 */
fun main() = runBlocking {
    val handler = NetworkRequestHandler()
    
    println("开始执行网络请求...")
    
    // 发起网络请求
    val response = withTimeoutOrNull(15_000) { // 15秒超时
        handler.fetchFromNetwork("https://httpbin.org/get")
    } ?: "请求超时"
    
    println("收到网络响应: ${response.take(100)}...") // 只显示前100个字符
    
    // 将响应保存到随机命名的.kt文件
    val fileName = handler.saveToRandomKotlinFile(response)
    
    println("程序执行完成！响应已保存到文件: $fileName")
}

/**
 * 另一个示例：并行发起多个网络请求
 */
suspend fun multipleRequestsExample() = runBlocking {
    val handler = NetworkRequestHandler()
    
    println("开始并行发起多个网络请求...")
    
    // 并行发起多个请求
    val requests = listOf(
        async { handler.fetchFromNetwork("https://httpbin.org/get") },
        async { handler.fetchFromNetwork("https://httpbin.org/headers") },
        async { handler.fetchFromNetwork("https://httpbin.org/user-agent") }
    )
    
    val responses = requests.awaitAll()
    
    // 将所有响应合并并保存到文件
    val combinedResponse = responses.joinToString("\n\n--- 分隔符 ---\n\n")
    handler.saveToRandomKotlinFile(combinedResponse, "multiple_requests_")
    
    println("并行请求完成！")
}