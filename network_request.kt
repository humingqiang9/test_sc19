import kotlinx.coroutines.*
import java.io.File
import kotlin.random.Random

suspend fun fetchNetworkData(url: String): String {
    return suspendCoroutine { continuation ->
        val connection = URL(url).openConnection()
        
        // 设置请求属性
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000
        connection.readTimeout = 5000
        
        try {
            connection.getInputStream().bufferedReader().use { reader ->
                val result = reader.readText()
                continuation.resume(result)
            }
        } catch (e: Exception) {
            continuation.resumeWithException(e)
        }
    }
}

fun generateRandomFileName(extension: String = "kt"): String {
    val randomChars = ('a'..'z').random() +
                      ('a'..'z').random() +
                      ('a'..'z').random() +
                      Random.nextInt(1000, 9999).toString()
    
    return "$randomChars.$extension"
}

suspend fun saveToFile(data: String): String {
    val fileName = generateRandomFileName("kt")
    val file = File(fileName)
    
    file.writeText(data)
    
    println("数据已保存到文件: $fileName")
    return fileName
}

fun main() = runBlocking {
    val scope = CoroutineScope(Job())
    
    try {
        println("开始获取网络数据...")
        
        // 发起网络请求
        val url = "https://jsonplaceholder.typicode.com/posts/1"
        val data = scope.async { fetchNetworkData(url) }.await()
        
        println("获取到的数据:")
        println(data)
        println("\n---\n")
        
        // 保存到文件
        val fileName = scope.async { saveToFile(data) }.await()
        
        println("操作完成！文件内容:")
        println(File(fileName).readText())
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}