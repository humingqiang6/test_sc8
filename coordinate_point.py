import random
import string
from dataclasses import dataclass
from typing import Tuple

# 模拟Scala样例类的Python数据类
@dataclass
class Point:
    """表示坐标点的类，类似Scala样例类"""
    x: float
    y: float
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def to_string(self):
        """模拟Scala样例类的toString方法"""
        return f"Point({self.x}, {self.y})"

def generate_random_filename(prefix="Point_", suffix=".txt"):
    """生成随机文件名"""
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"{prefix}{random_part}{suffix}"

def save_point_to_random_file(point: Point):
    """将坐标点保存到随机命名的文件中"""
    filename = generate_random_filename()
    
    with open(filename, 'w', encoding='utf-8') as file:
        file.write(str(point))
    
    return filename

# 创建坐标点实例
point = Point(3.5, 4.2)

# 保存到随机命名的文件
random_filename = save_point_to_random_file(point)

print(f"坐标点已保存到文件: {random_filename}")
print(f"坐标点内容: {point}")
print(f"文件内容: {open(random_filename).read()}")