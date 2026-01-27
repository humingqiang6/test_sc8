object PatternMatchingExample {
  
  // Función que usa pattern matching para evaluar diferentes tipos de valores
  def evaluate(value: Any): String = value match {
    case n: Int if n > 0 => s"Entero positivo: $n"
    case n: Int if n < 0 => s"Entero negativo: $n"
    case 0 => "Cero"
    case s: String if s.isEmpty => "Cadena vacía"
    case s: String => s"Cadena: $s"
    case b: Boolean => s"Booleano: $b"
    case list: List[_] => s"Lista con ${list.size} elementos"
    case _ => "Tipo desconocido"
  }
  
  // Función que procesa una lista usando pattern matching
  def processList[T](list: List[T]): String = list match {
    case Nil => "La lista está vacía"
    case head :: Nil => s"Un solo elemento: $head"
    case head :: tail => s"Primer elemento: $head, resto: ${tail.size} elementos"
  }
  
  // Función que maneja opciones con pattern matching
  def safeDivide(a: Double, b: Double): String = (a, b) match {
    case (_, 0) => "Error: División por cero"
    case (a, b) => s"Resultado: ${a / b}"
  }
  
  def main(args: Array[String]): Unit = {
    println("=== Ejemplos de Pattern Matching en Scala ===\n")
    
    println("Evaluación de diferentes tipos:")
    println(evaluate(42))
    println(evaluate(-5))
    println(evaluate(0))
    println(evaluate("Hola"))
    println(evaluate(""))
    println(evaluate(true))
    println(evaluate(List(1, 2, 3)))
    println()
    
    println("Procesamiento de listas:")
    println(processList(Nil))
    println(processList(List("único")))
    println(processList(List(1, 2, 3, 4, 5)))
    println()
    
    println("División segura:")
    println(safeDivide(10.0, 2.0))
    println(safeDivide(5.0, 0.0))
  }
}