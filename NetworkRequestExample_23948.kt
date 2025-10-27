import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

class NetworkRequestExample {
    suspend fun makeNetworkRequest(): String = withContext(Dispatchers.IO) {
        try {
            val url = URL("https://httpbin.org/get") // 示例API
            val connection = url.openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin-Coroutine-Client/1.0")
            
            val response = StringBuilder()
            val reader = BufferedReader(InputStreamReader(connection.inputStream))
            reader.use { it.lines().forEach { line -> response.append(line) } }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

suspend fun main() {
    val example = NetworkRequestExample()
    
    println("发起网络请求...")
    val result = example.makeNetworkRequest()
    println("响应结果: $result")
    
    // 也可以使用launch在后台发起请求
    val job = GlobalScope.launch {
        val backgroundResult = example.makeNetworkRequest()
        println("后台请求结果: $backgroundResult")
    }
    
    job.join() // 等待后台任务完成
    println("所有请求完成")
}