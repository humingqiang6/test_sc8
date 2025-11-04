// 定义一个Scala样例类来表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 4.2)
  
  // 保存到随机命名的文件中
  import java.io.PrintWriter
  import scala.util.Random
  
  val randomFileName = s"Point_${Random.nextInt(100000)}.txt"
  val writer = new PrintWriter(randomFileName)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $randomFileName")
  println(s"坐标点内容: $point")
}