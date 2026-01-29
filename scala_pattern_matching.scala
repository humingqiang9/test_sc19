/**
 * Función en Scala que utiliza pattern matching
 * para operar con diferentes tipos de datos.
 */

object PatternMatchingExample {
  
  /**
   * Función que clasifica valores usando pattern matching
   * con guardas (condiciones adicionales).
   */
  def classifyAndEvaluate(value: Any): String = value match {
    case n: Int if n > 0 => s"Entero positivo: $n"
    case n: Int if n < 0 => s"Entero negativo: $n"
    case n: Int if n == 0 => "Cero"
    case s: String if s.isEmpty => "Cadena vacía"
    case s: String if s.length > 10 => s"Cadena larga (${s.length} caracteres): $s"
    case s: String => s"Cadena corta: $s"
    case b: Boolean if b => "Boolean verdadero"
    case b: Boolean if !b => "Boolean falso"
    case null => "Valor nulo"
    case _ => "Tipo desconocido"
  }
  
  /**
   * Función que procesa una lista usando pattern matching
   * para casos base y recursivos.
   */
  def processList[A](list: List[A]): String = list match {
    case Nil => "Lista vacía"
    case head :: Nil => s"Lista con un elemento: $head"
    case head :: tail => s"Lista con cabeza $head y cola de ${tail.length} elementos"
  }
  
  /**
   * Función que demuestra pattern matching con case class.
   */
  sealed trait Shape
  case class Circle(radius: Double) extends Shape
  case class Rectangle(width: Double, height: Double) extends Shape
  case class Square(side: Double) extends Shape
  
  def describeShape(shape: Shape): String = shape match {
    case Circle(r) if r > 0 => s"Círculo con radio $r"
    case Circle(_) => "Círculo inválido"
    case Rectangle(w, h) if w > 0 && h > 0 => s"Rectángulo de ${w}x${h}"
    case Rectangle(_, _) => "Rectángulo inválido"
    case Square(s) if s > 0 => s"Cuadrado de lado $s"
    case Square(_) => "Cuadrado inválido"
  }
  
  // Ejemplos de uso
  def main(args: Array[String]): Unit = {
    println("=== Ejemplos de classifyAndEvaluate ===")
    println(classifyAndEvaluate(42))
    println(classifyAndEvaluate(-5))
    println(classifyAndEvaluate(0))
    println(classifyAndEvaluate("Hola"))
    println(classifyAndEvaluate("Esta es una cadena muy larga"))
    println(classifyAndEvaluate(""))
    println(classifyAndEvaluate(true))
    println(classifyAndEvaluate(false))
    println(classifyAndEvaluate(null))
    println(classifyAndEvaluate(3.14))
    
    println("\n=== Ejemplos de processList ===")
    println(processList(List()))
    println(processList(List(1)))
    println(processList(List(1, 2, 3, 4, 5)))
    
    println("\n=== Ejemplos de describeShape ===")
    println(describeShape(Circle(5.0)))
    println(describeShape(Circle(-1.0)))
    println(describeShape(Rectangle(4.0, 6.0)))
    println(describeShape(Square(3.0)))
  }
}
