/**
 * 学生信息类，包含学生的基本信息和相关方法
 */
public class StudentInfo_893749 {
    
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 构造函数
    public StudentInfo_893749(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // 无参构造函数
    public StudentInfo_893749() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }
    
    // Getter方法
    public String getName() {
        return name;
    }
    
    public int getAge() {
        return age;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public String getMajor() {
        return major;
    }
    
    public double getGpa() {
        return gpa;
    }
    
    // Setter方法
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }
    
    // 计算成绩等级的方法
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A (Excellent)";
        } else if (gpa >= 3.0) {
            return "B (Good)";
        } else if (gpa >= 2.0) {
            return "C (Average)";
        } else if (gpa >= 1.0) {
            return "D (Below Average)";
        } else {
            return "F (Fail)";
        }
    }
    
    // 检查是否为优秀学生
    public boolean isExcellentStudent() {
        return gpa >= 3.7;
    }
    
    // 更新GPA
    public void updateGpa(double newGpa) {
        if (newGpa >= 0.0 && newGpa <= 4.0) {
            this.gpa = newGpa;
            System.out.println("GPA updated successfully!");
        } else {
            System.out.println("Invalid GPA value. Please enter a value between 0.0 and 4.0");
        }
    }
    
    // 显示学生信息
    public void displayStudentInfo() {
        System.out.println("=== Student Information ===");
        System.out.println("Name: " + name);
        System.out.println("Age: " + age);
        System.out.println("Student ID: " + studentId);
        System.out.println("Major: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("Grade Level: " + getGradeLevel());
        System.out.println("Excellent Student: " + (isExcellentStudent() ? "Yes" : "No"));
        System.out.println("============================");
    }
    
    // 重写toString方法
    @Override
    public String toString() {
        return "StudentInfo_893749{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }
    
    // 主方法，用于测试
    public static void main(String[] args) {
        // 创建学生对象
        StudentInfo_893749 student1 = new StudentInfo_893749("Alice Johnson", 20, "S001", "Computer Science", 3.8);
        StudentInfo_893749 student2 = new StudentInfo_893749();
        
        // 设置第二个学生的信息
        student2.setName("Bob Smith");
        student2.setAge(19);
        student2.setStudentId("S002");
        student2.setMajor("Mathematics");
        student2.setGpa(3.2);
        
        // 显示学生信息
        student1.displayStudentInfo();
        student2.displayStudentInfo();
        
        // 测试方法
        System.out.println("Is " + student1.getName() + " an excellent student? " + student1.isExcellentStudent());
        System.out.println("Is " + student2.getName() + " an excellent student? " + student2.isExcellentStudent());
        
        // 更新GPA
        student2.updateGpa(3.9);
        System.out.println("After updating, is " + student2.getName() + " an excellent student? " + student2.isExcellentStudent());
    }
}