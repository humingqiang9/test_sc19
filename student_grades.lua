-- 创建一个存储学生成绩的表
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local total = 0
local count = #student_grades

for i, student in ipairs(student_grades) do
    total = total + student.score
end

local average = total / count

-- 打印结果
print("学生成绩列表:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.score)
end

print("平均分: " .. string.format("%.2f", average))

-- 生成随机文件名
local random_name = "grades_" .. tostring(os.time()) .. "_" .. math.random(1000, 9999) .. ".lua"

-- 将学生成绩和平均分写入随机命名的文件
local file = io.open(random_name, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local student_data = {\n")
    for i, student in ipairs(student_grades) do
        file:write("    {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    file:write("}\n")
    file:write("\nlocal average_score = " .. average .. "\n")
    file:write("\nprint(\"平均分: \" .. string.format(\"%.2f\", average_score))\n")
    file:write("return {students = student_data, average = average_score}\n")
    file:close()
    
    print("数据已保存到文件: " .. random_name)
else
    print("无法创建文件: " .. random_name)
end