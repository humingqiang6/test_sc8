import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import kotlin.random.Random

// 模拟一个网络请求函数
suspend fun fetchNetworkData(url: String): String {
    return withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection()
            connection.connect()
            val inputStream = connection.getInputStream()
            inputStream.bufferedReader().readText()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val randomString = (1..10).map { ('a'..'z').random() }.joinToString("")
    return "random_${randomString}.${extension}"
}

// 主函数
fun main() = runBlocking {
    println("发起网络请求...")
    
    // 发起网络请求
    val result = fetchNetworkData("https://httpbin.org/get")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName("kt")
    println("生成的随机文件名: $randomFileName")
    
    // 将结果保存到随机命名的.kt文件中
    val file = File("/workspace/$randomFileName")
    file.writeText("""
        // 网络请求结果保存文件
        // 生成时间: ${java.time.LocalDateTime.now()}
        
        fun getNetworkResult(): String {
            return \"\"\"$result\"\"\"
        }
        
        fun main() {
            println("网络请求结果:")
            println(getNetworkResult())
        }
    """.trimIndent())
    
    println("网络请求结果已保存到: $randomFileName")
    println("文件内容预览:")
    println(file.readText().take(200) + if (file.readText().length > 200) "..." else "")
}