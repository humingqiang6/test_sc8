import kotlin.random.Random

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val randomString = (1..10).map { ('a'..'z').random() }.joinToString("")
    return "random_${randomString}.${extension}"
}

// 模拟网络请求结果
fun simulateNetworkRequest(): String {
    return """
        {
          "url": "https://httpbin.org/get",
          "args": {},
          "headers": {
            "Accept": "*/*",
            "Host": "httpbin.org",
            "User-Agent": "curl/7.x.x"
          },
          "origin": "192.168.1.1"
        }
    """.trimIndent()
}

// 主函数
fun main() {
    println("模拟网络请求...")
    
    // 模拟网络请求
    val result = simulateNetworkRequest()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName("kt")
    println("生成的随机文件名: $randomFileName")
    
    // 将结果保存到随机命名的.kt文件中
    val fileContent = """
        // 网络请求结果保存文件
        // 生成时间: ${java.time.LocalDateTime.now()}
        
        fun getNetworkResult(): String {
            return \"\"\"$result\"\"\"
        }
        
        fun main() {
            println("网络请求结果:")
            println(getNetworkResult())
        }
    """.trimIndent()
    
    // 保存到文件
    val file = java.io.File("/workspace/$randomFileName")
    file.writeText(fileContent)
    
    println("网络请求结果已保存到: $randomFileName")
    println("文件内容预览:")
    println(file.readText().take(200) + if (file.readText().length > 200) "..." else "")
    
    println("\n任务完成！")
}