# Kotlin协程网络请求示例

这个项目演示了如何使用Kotlin协程发起网络请求并将结果保存到随机命名的.kt文件中。

## 文件说明

- `CompleteCoroutinesNetworkExample.kt`: 主要示例代码，包含完整的网络请求和文件保存逻辑
- `NetworkRequestHandler`: 网络请求处理类
- `build.gradle.kts`: Gradle构建文件（如果使用Gradle构建系统）

## 代码特性

1. **协程网络请求**:
   - 使用`kotlinx.coroutines`库
   - 在`Dispatchers.IO`中执行网络操作
   - 包含超时处理和错误处理

2. **随机文件命名**:
   - 使用`UUID.randomUUID()`生成唯一文件名
   - 将网络响应保存为.kt文件格式

3. **并行请求支持**:
   - 演示如何并行发起多个网络请求
   - 使用`async`和`awaitAll`实现并发

## 运行方法

### 方法1: 使用Gradle
```bash
./gradlew run
```

### 方法2: 使用Kotlin编译器
```bash
# 编译
kotlinc CompleteCoroutinesNetworkExample.kt -cp libs/kotlinx-coroutines-core-jvm-1.6.4.jar -include-runtime -d NetworkExample.jar

# 运行
kotlin -cp NetworkExample.jar:libs/kotlinx-coroutines-core-jvm-1.6.4.jar CompleteCoroutinesNetworkExampleKt
```

## 依赖项

- Kotlin 1.5+
- kotlinx-coroutines-core 1.6.4
- Java 11+ (用于Http Client API)

## 功能说明

1. `fetchFromNetwork()` - 发起HTTP GET请求
2. `saveToRandomKotlinFile()` - 将响应保存到随机命名的.kt文件
3. `main()` - 主函数演示完整的请求-保存流程
4. `multipleRequestsExample()` - 演示并行请求的示例

该代码展示了现代Kotlin中使用协程进行异步编程的最佳实践，包括网络请求、错误处理和文件I/O操作。