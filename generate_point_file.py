import uuid

# 定义Scala样例类的内容
scala_code = '''// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 创建一个坐标点实例
val point = Point(3.5, 7.2)

println(point)
'''

# 生成随机文件名
random_filename = f"point_{str(uuid.uuid4())[:8]}.scala"

# 将Scala代码写入随机命名的文件
with open(random_filename, 'w') as file:
    file.write(scala_code)

print(f"样例类已保存到文件: {random_filename}")
print("文件内容:")
print(scala_code)