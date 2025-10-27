-- 学生成绩数据
local student_data = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95},
}

local average_score = 87.6

print("平均分: " .. string.format("%.2f", average_score))
return {students = student_data, average = average_score}
