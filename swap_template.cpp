#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名的函数
std::string generateRandomFileName(const std::string& extension = ".cpp") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 999999);
    
    std::time_t now = std::time(nullptr);
    char time_str[100];
    std::strftime(time_str, sizeof(time_str), "%Y%m%d_%H%M%S", std::localtime(&now));
    
    int random_num = dis(gen);
    return std::string("swap_template_") + time_str + "_" + std::to_string(random_num) + extension;
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    swap(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "交换前: a = " << a << ", b = " << b << std::endl;
    swap(a, b);
    std::cout << "交换后: a = " << a << ", b = " << b << std::endl;
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    swap(str1, str2);
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    // 将模板函数代码保存到随机命名的文件中
    std::string random_filename = generateRandomFileName(".cpp");
    std::ofstream file(random_filename);
    
    if (file.is_open()) {
        file << "#include <iostream>\n";
        file << "#include <fstream>\n";
        file << "#include <string>\n";
        file << "#include <random>\n";
        file << "#include <ctime>\n\n";
        
        file << "// 模板函数：交换两个变量的值\n";
        file << "template<typename T>\n";
        file << "void swap(T& a, T& b) {\n";
        file << "    T temp = a;\n";
        file << "    a = b;\n";
        file << "    b = temp;\n";
        file << "}\n\n";
        
        file << "int main() {\n";
        file << "    // 示例：交换整数\n";
        file << "    int x = 10, y = 20;\n";
        file << "    std::cout << \"交换前: x = \" << x << \", y = \" << y << std::endl;\n";
        file << "    swap(x, y);\n";
        file << "    std::cout << \"交换后: x = \" << x << \", y = \" << y << std::endl;\n\n";
        
        file << "    return 0;\n";
        file << "}\n";
        
        file.close();
        std::cout << "模板函数代码已保存到文件: " << random_filename << std::endl;
    } else {
        std::cout << "无法创建文件!" << std::endl;
    }
    
    return 0;
}