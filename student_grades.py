import random
import time

# 创建一个存储学生成绩的列表（模拟Lua表）
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "钱七", "score": 95}
]

# 计算平均分
total = sum(student["score"] for student in student_grades)
count = len(student_grades)
average = total / count

# 打印结果
print("学生成绩列表:")
for student in student_grades:
    print(f"  {student['name']}: {student['score']}")

print(f"平均分: {average:.2f}")

# 生成随机文件名
random_name = f"grades_{int(time.time())}_{random.randint(1000, 9999)}.lua"

# 将学生成绩和平均分写入随机命名的文件（生成Lua格式）
with open(random_name, "w", encoding="utf-8") as file:
    file.write("-- 学生成绩数据\n")
    file.write("local student_data = {\n")
    for student in student_grades:
        file.write(f'    {{name = "{student["name"]}", score = {student["score"]}}},\n')
    file.write("}\n")
    file.write(f"\nlocal average_score = {average}\n")
    file.write('\nprint("平均分: " .. string.format("%.2f", average_score))\n')
    file.write("return {students = student_data, average = average_score}\n")
    
    print(f"数据已保存到文件: {random_name}")