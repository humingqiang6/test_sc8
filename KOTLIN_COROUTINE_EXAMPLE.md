# 使用Kotlin协程发起网络请求并保存到随机命名的.kt文件

## 项目结构

```
kotlin-network-request-demo/
├── build.gradle.kts
├── gradle.properties
├── settings.gradle.kts
├── src/
│   └── main/
│       └── kotlin/
│           └── NetworkRequest.kt
└── gradlew
```

## 1. build.gradle.kts

```kotlin
plugins {
    kotlin("jvm") version "1.8.0"
    application
}

group = "com.example"
version = "1.0-SNAPSHOT"

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")
    implementation("org.jsoup:jsoup:1.15.3") // 用于网络请求，也可以使用其他HTTP库
    testImplementation(kotlin("test"))
}

tasks.test {
    useJUnitPlatform()
}

kotlin {
    jvmToolchain(11)
}

application {
    mainClass.set("NetworkRequestKt")
}
```

## 2. settings.gradle.kts

```kotlin
rootProject.name = "kotlin-network-request-demo"
```

## 3. gradle.properties

```properties
kotlin.code.style=official
```

## 4. NetworkRequest.kt (src/main/kotlin/)

```kotlin
import kotlinx.coroutines.*
import org.jsoup.Jsoup
import java.io.File
import java.util.*

// 使用Kotlin协程发起网络请求的函数
suspend fun makeNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        try {
            // 示例：获取网页内容，也可以使用其他HTTP客户端库
            val response = Jsoup.connect("https://httpbin.org/get")
                .timeout(10000)
                .execute()
            
            // 返回响应体内容
            "网络请求结果: ${response.body()}"
        } catch (e: Exception) {
            "网络请求失败: ${e.message}"
        }
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = "request_result_${random.nextInt(100000)}.kt"
    return fileName
}

// 将内容保存到随机命名的.kt文件
suspend fun saveResultToRandomFile(content: String) {
    val fileName = generateRandomFileName()
    val filePath = System.getProperty("user.dir") + "/$fileName"
    
    withContext(Dispatchers.IO) {
        File(filePath).writeText(content)
        println("结果已保存到文件: $filePath")
    }
}

// 主函数
fun main() = runBlocking {
    println("开始执行网络请求...")
    
    try {
        val result = makeNetworkRequest()
        println("请求完成，结果长度: ${result.length} 字符")
        
        saveResultToRandomFile(result)
        println("程序执行完成")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}
```

## 5. 使用Gradle Wrapper创建

如果需要创建Gradle Wrapper，请在项目根目录下运行：

```bash
gradle wrapper --gradle-version 7.4.2
```

## 6. 运行项目

```bash
# 使用Gradle运行
./gradlew run

# 或者先编译再运行
./gradlew build
java -jar build/libs/kotlin-network-request-demo-1.0-SNAPSHOT.jar
```

## 使用其他HTTP客户端库

### 使用Ktor客户端

如果要使用Ktor HTTP客户端，首先在`build.gradle.kts`中添加依赖：

```kotlin
dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")
    implementation("io.ktor:ktor-client-core:2.2.1")
    implementation("io.ktor:ktor-client-cio:2.2.1")
    testImplementation(kotlin("test"))
}
```

然后修改NetworkRequest.kt:

```kotlin
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 使用Ktor客户端发起网络请求
suspend fun makeNetworkRequest(): String {
    val client = HttpClient(CIO)
    
    return try {
        val response: String = client.get("https://httpbin.org/get").bodyAsText()
        "网络请求结果: $response"
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    } finally {
        client.close()
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = "request_result_${random.nextInt(100000)}.kt"
    return fileName
}

// 将内容保存到随机命名的.kt文件
suspend fun saveResultToRandomFile(content: String) {
    val fileName = generateRandomFileName()
    val filePath = System.getProperty("user.dir") + "/$fileName"
    
    withContext(Dispatchers.IO) {
        File(filePath).writeText(content)
        println("结果已保存到文件: $filePath")
    }
}

// 主函数
fun main() = runBlocking {
    println("开始执行网络请求...")
    
    try {
        val result = makeNetworkRequest()
        println("请求完成，结果长度: ${result.length} 字符")
        
        saveResultToRandomFile(result)
        println("程序执行完成")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}
```

## 核心概念说明

1. **协程 (Coroutines)**: 使用`kotlinx.coroutines`库提供的异步编程能力
2. **Dispatchers.IO**: 用于执行I/O密集型任务，如网络请求和文件操作
3. **runBlocking**: 启动协程的主函数
4. **withContext**: 在不同调度器之间切换上下文
5. **suspend函数**: 可以在协程中挂起执行的函数

这个实现展示了如何使用Kotlin协程发起网络请求，并将结果保存到一个随机命名的.kt文件中。