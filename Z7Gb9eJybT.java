public class Z7Gb9eJybT {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 构造函数
    public Z7Gb9eJybT(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // 无参构造函数
    public Z7Gb9eJybT() {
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
        this.age = age;
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public void setGpa(double gpa) {
        this.gpa = gpa;
    }
    
    // 显示学生信息的方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }
    
    // 计算成绩等级的方法
    public String getGrade() {
        if (gpa >= 3.7) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B";
        } else if (gpa >= 2.0) {
            return "C";
        } else if (gpa >= 1.0) {
            return "D";
        } else {
            return "F";
        }
    }
    
    // 判断是否为优秀学生的方法
    public boolean isExcellentStudent() {
        return gpa >= 3.7;
    }
    
    // 更新GPA的方法
    public void updateGpa(double newGpa) {
        if (newGpa >= 0.0 && newGpa <= 4.0) {
            this.gpa = newGpa;
            System.out.println("GPA已更新为: " + newGpa);
        } else {
            System.out.println("无效的GPA值，GPA应在0.0到4.0之间");
        }
    }
    
    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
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
        Z7Gb9eJybT student1 = new Z7Gb9eJybT("张三", 20, "2021001", "计算机科学", 3.8);
        Z7Gb9eJybT student2 = new Z7Gb9eJybT();
        
        // 显示学生信息
        student1.displayInfo();
        System.out.println();
        
        // 测试getter和setter方法
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2021002");
        student2.setMajor("软件工程");
        student2.setGpa(3.5);
        
        System.out.println("学生2信息:");
        System.out.println("姓名: " + student2.getName());
        System.out.println("年龄: " + student2.getAge());
        System.out.println("学号: " + student2.getStudentId());
        System.out.println("专业: " + student2.getMajor());
        System.out.println("GPA: " + student2.getGpa());
        System.out.println();
        
        // 测试成绩等级
        System.out.println(student1.getName() + " 的成绩等级: " + student1.getGrade());
        System.out.println(student2.getName() + " 的成绩等级: " + student2.getGrade());
        
        // 测试是否为优秀学生
        System.out.println(student1.getName() + " 是优秀学生: " + student1.isExcellentStudent());
        System.out.println(student2.getName() + " 是优秀学生: " + student2.isExcellentStudent());
        
        // 测试更新GPA
        student2.updateGpa(3.9);
        System.out.println("更新后 " + student2.getName() + " 是优秀学生: " + student2.isExcellentStudent());
        
        // 测试toString方法
        System.out.println("\n使用toString方法:");
        System.out.println(student1.toString());
        System.out.println(student2.toString());
    }
}