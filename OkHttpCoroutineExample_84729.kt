import kotlinx.coroutines.*
import okhttp3.*
import java.io.IOException

class OkHttpCoroutineExample {
    private val client = OkHttpClient()
    
    suspend fun makeNetworkRequest(): String = withContext(Dispatchers.IO) {
        val request = Request.Builder()
            .url("https://httpbin.org/get")
            .build()
        
        return@withContext try {
            client.newCall(request).execute().use { response ->
                if (response.isSuccessful) {
                    response.body?.string() ?: "Empty response body"
                } else {
                    "Request failed: ${response.code}"
                }
            }
        } catch (e: IOException) {
            "Network error: ${e.message}"
        }
    }
}

suspend fun main() {
    val example = OkHttpCoroutineExample()
    
    println("使用OkHttp和协程发起网络请求...")
    
    // 使用async并发发起多个请求
    val deferredResults = List(3) { 
        GlobalScope.async { 
            example.makeNetworkRequest() 
        } 
    }
    
    // 等待所有请求完成
    val results = deferredResults.awaitAll()
    
    results.forEachIndexed { index, result ->
        println("请求 $index 结果: ${result.take(100)}...") // 只显示前100个字符
    }
    
    println("所有并发请求完成")
}