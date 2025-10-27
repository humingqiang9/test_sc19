import random
import string
import os

# 定义Scala样例类的内容
scala_code = '''// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($$x, $$y)"
}

// 示例点实例
val point = Point(3.5, 4.2)
println(s"创建的点: $$point")
'''

# 生成随机文件名
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"point_{random_string}.scala"

# 生成随机文件名
random_filename = generate_random_filename()

# 将Scala代码写入随机命名的文件
with open(random_filename, 'w') as file:
    file.write(scala_code)

print(f"Scala样例类已保存到文件: {random_filename}")
print("文件内容:")
print(scala_code)