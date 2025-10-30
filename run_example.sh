#!/bin/bash

echo "Kotlin协程网络请求示例"
echo "========================"

echo "1. 检查环境..."
if ! command -v java &> /dev/null; then
    echo "错误: 未找到Java"
    exit 1
fi

echo "Java已安装: $(java -version 2>&1 | head -n1)"

echo ""
echo "2. 要运行此示例，请按以下步骤操作："
echo ""
echo "步骤1: 安装Kotlin (如果尚未安装)"
echo "  - 下载Kotlin编译器: https://github.com/JetBrains/kotlin/releases"
echo "  - 或者使用包管理器安装"
echo ""
echo "步骤2: 编译项目"
echo "  kotlinc NetworkRequestExample.kt -cp .:libs/kotlinx-coroutines-core.jar -include-runtime -d NetworkRequestExample.jar"
echo ""
echo "步骤3: 运行程序"
echo "  java -jar NetworkRequestExample.jar"
echo ""
echo "或者使用Gradle构建和运行:"
echo "  ./gradlew run"
echo ""
echo "注意: 由于当前环境限制，我们无法直接运行Kotlin代码。"
echo "      但是NetworkRequestExample.kt文件已经包含了完整的功能实现。"
echo ""
echo "NetworkRequestExample.kt的功能:"
echo "- 使用Kotlin协程发起网络请求"
echo "- 通过Java HttpClient库访问https://httpbin.org/get"
echo "- 将网络响应数据保存到随机命名的.kt文件中"
echo "- 包含错误处理机制"