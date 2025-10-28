import random
import string
import os

def generate_random_filename(extension=".scala"):
    """生成随机文件名"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"point_{random_string}{extension}"

def create_scala_point_class():
    """创建Scala样例类表示坐标点"""
    scala_code = '''// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($$x, $$y)"
}

// 示例使用
val point = Point(3.5, 4.2)
println(point)
'''
    return scala_code

def save_to_random_file():
    """将Scala样例类保存到随机命名的文件中"""
    scala_code = create_scala_point_class()
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as file:
        file.write(scala_code)
    
    print(f"Scala样例类已保存到文件: {random_filename}")
    print("文件内容:")
    print(scala_code)
    
    return random_filename

if __name__ == "__main__":
    save_to_random_file()