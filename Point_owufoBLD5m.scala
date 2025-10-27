// Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 示例用法
object PointDemo extends App {
  val point1 = Point(3.5, 4.2)
  val point2 = Point(-1.0, 2.7)
  
  println(s"Point 1: $point1")
  println(s"Point 2: $point2")
  
  // 使用样例类的特性
  println(s"Point 1 x coordinate: ${point1.x}")
  println(s"Point 1 y coordinate: ${point1.y}")
  
  // 复制并修改
  val modifiedPoint = point1.copy(y = 10.0)
  println(s"Modified point: $modifiedPoint")
  
  // 比较
  println(s"Are point1 and point2 equal? ${point1 == point2}")
}