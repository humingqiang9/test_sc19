import kotlinx.coroutines.*
import kotlinx.serialization.Serializable
import kotlinx.serialization.json.Json
import java.io.File
import kotlin.random.Random

@Serializable
data class ApiResponse(
    val message: String,
    val timestamp: Long
)

fun generateRandomFileName(): String {
    val randomChars = (1..10).map { ('a'..'z').random() }.joinToString("")
    return "$randomChars.kt"
}

suspend fun fetchNetworkData(url: String): String {
    return withContext(Dispatchers.IO) {
        try {
            val response = okhttp3.OkHttpClient().newCall(
                okhttp3.Request.Builder()
                    .url(url)
                    .build()
            ).execute()

            if (response.isSuccessful) {
                response.body?.string() ?: "No data received"
            } else {
                "Error: ${response.code}"
            }
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

suspend fun saveToFile(content: String, fileName: String): Boolean {
    return withContext(Dispatchers.IO) {
        try {
            File(fileName).writeText(content)
            println("Successfully saved to file: $fileName")
            true
        } catch (e: Exception) {
            println("Failed to save file: ${e.message}")
            false
        }
    }
}

fun main() = runBlocking {
    println("Starting network request with Kotlin Coroutines...")
    
    // 生成随机文件名
    val fileName = generateRandomFileName()
    println("Saving to random file: $fileName")
    
    // 发起网络请求
    println("Fetching data from API...")
    val result = fetchNetworkData("https://api.github.com")
    
    // 保存到文件
    saveToFile(result, fileName)
    
    println("Done!")
}