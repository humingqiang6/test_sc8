// Scala trait with both abstract and concrete methods
trait AnimalBehavior {
  // Abstract methods (no implementation)
  def makeSound(): String
  def move(): String
  
  // Concrete method (with implementation)
  def sleep(): String = {
    "The animal is sleeping peacefully"
  }
  
  // Another concrete method
  def eat(food: String): String = {
    s"The animal is eating $food"
  }
}

// Example implementation of the trait
class Dog extends AnimalBehavior {
  def makeSound(): String = "Woof!"
  
  def move(): String = "Running on four legs"
}

// Example usage
object TraitExample extends App {
  val dog = new Dog
  println(dog.makeSound())  // Output: Woof!
  println(dog.move())       // Output: Running on four legs
  println(dog.sleep())      // Output: The animal is sleeping peacefully
  println(dog.eat("bones")) // Output: The animal is eating bones
}