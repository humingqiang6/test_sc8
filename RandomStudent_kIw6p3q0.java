public class RandomStudent_kIw6p3q0 {
    // 私有成员变量
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public RandomStudent_kIw6p3q0() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    public RandomStudent_kIw6p3q0(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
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

    // 其他有用的方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }

    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    public int getGraduationYear(int currentYear) {
        // 假设标准4年制
        return currentYear + 4;
    }

    @Override
    public String toString() {
        return "RandomStudent_kIw6p3q0{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }

    public static void main(String[] args) {
        // 测试RandomStudent_kIw6p3q0类
        RandomStudent_kIw6p3q0 student1 = new RandomStudent_kIw6p3q0("张三", 20, "2021001", "计算机科学", 3.7);
        RandomStudent_kIw6p3q0 student2 = new RandomStudent_kIw6p3q0();

        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2021002");
        student2.setMajor("数学");
        student2.setGpa(3.2);

        System.out.println("=== 学生1信息 ===");
        student1.displayInfo();
        System.out.println("是否优秀学生: " + student1.isExcellentStudent());
        System.out.println("预计毕业年份: " + student1.getGraduationYear(2023));

        System.out.println("\n=== 学生2信息 ===");
        student2.displayInfo();
        System.out.println("是否优秀学生: " + student2.isExcellentStudent());
        System.out.println("预计毕业年份: " + student2.getGraduationYear(2023));

        System.out.println("\n=== 使用toString方法 ===");
        System.out.println(student1.toString());
        System.out.println(student2.toString());
    }
}