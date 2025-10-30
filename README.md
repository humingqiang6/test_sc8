# Kotlin协程网络请求示例

此项目演示了如何使用Kotlin协程发起网络请求并将结果保存到随机命名的.kt文件中。

## 代码说明

`SimpleNetworkRequest.kt` 文件包含了完整的示例代码：

```kotlin
import kotlinx.coroutines.*
import java.io.File
import java.util.*

fun main() = runBlocking {
    // 模拟网络请求
    val result = performNetworkRequest()
    
    // 生成随机文件名（以.kt结尾）
    val randomFileName = "result_${UUID.randomUUID()}.kt"
    
    // 将结果保存到随机命名的.kt文件
    File(randomFileName).writeText(result)
    
    println("网络请求结果已保存到: $randomFileName")
}

// 模拟网络请求的函数
suspend fun performNetworkRequest(): String = withContext(Dispatchers.IO) {
    // 模拟网络延迟
    delay(500)
    
    // 返回模拟的网络请求结果
    """
        // 网络请求结果
        val response = mapOf(
            "status" to "success",
            "data" to "Sample data from network request",
            "timestamp" to "${System.currentTimeMillis()}",
            "coroutineId" to "${Thread.currentThread().name}"
        )
        
        fun printResponse() {
            println("Response: \$response")
        }
    """.trimIndent()
}
```

## 运行说明

要运行此代码，您需要：

1. 安装Kotlin环境
2. 下载Kotlin协程库
3. 编译并运行代码

### 编译命令：
```bash
kotlinc -cp kotlinx-coroutines-core-jvm-1.6.4.jar:. SimpleNetworkRequest.kt -include-runtime -d SimpleNetworkRequest.jar
```

### 运行命令：
```bash
kotlin -cp kotlinx-coroutines-core-jvm-1.6.4.jar:. SimpleNetworkRequestKt
```

## 实际网络请求示例

在实际应用中，您可以使用以下方式发起真实的网络请求：

```kotlin
import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

suspend fun realNetworkRequest(): String = withContext(Dispatchers.IO) {
    try {
        // 发起实际的网络请求
        val response = URL("https://httpbin.org/get").readText()
        
        // 生成随机文件名
        val randomFileName = "response_${UUID.randomUUID()}.kt"
        
        // 保存响应到随机命名的.kt文件
        File(randomFileName).writeText("""
            // 网络请求响应
            val response = \"\"\"$response\"\"\"
            
            fun printResponse() {
                println("Response: $response")
            }
        """.trimIndent())
        
        "响应已保存到: $randomFileName"
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}
```

运行此代码后，将在当前目录下生成一个随机命名的.kt文件，其中包含网络请求的结果。