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
            """{"error": "${e.message}", "status": "failed"}"""
        }
    }
}

// 将数据保存到随机命名的.kt文件中
fun saveToRandomKtFile(content: String): String {
    val randomFileName = "GeneratedFile_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("数据已保存到文件: $randomFileName")
    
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
            // 生成时间: ${Date()}
            
            object NetworkResponse {
                const val response = "${networkResponse.replace("\"", "\\\"").replace("\n", "\\n")}"
                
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
        
        println("任务完成！文件 $fileName 已创建。")
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}