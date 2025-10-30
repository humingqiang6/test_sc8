#include <iostream>
#include <string>

// Base class
class Animal {
protected:
    std::string name;
    int age;

public:
    // Constructor
    Animal(const std::string& animalName, int animalAge) : name(animalName), age(animalAge) {
        std::cout << "Animal constructor called for " << name << std::endl;
    }

    // Virtual destructor
    virtual ~Animal() {
        std::cout << "Animal destructor called for " << name << std::endl;
    }

    // Virtual function that can be overridden
    virtual void makeSound() const {
        std::cout << name << " makes a sound." << std::endl;
    }

    // Regular member function
    void eat() const {
        std::cout << name << " is eating." << std::endl;
    }

    // Getter functions
    std::string getName() const { return name; }
    int getAge() const { return age; }
};

// Derived class
class Dog : public Animal {
private:
    std::string breed;

public:
    // Constructor - calls base class constructor
    Dog(const std::string& dogName, int dogAge, const std::string& dogBreed) 
        : Animal(dogName, dogAge), breed(dogBreed) {
        std::cout << "Dog constructor called for " << name << std::endl;
    }

    // Destructor
    ~Dog() {
        std::cout << "Dog destructor called for " << name << std::endl;
    }

    // Override the virtual function from base class
    void makeSound() const override {
        std::cout << name << " barks: Woof! Woof!" << std::endl;
    }

    // Additional method specific to Dog
    void wagTail() const {
        std::cout << name << " wags tail." << std::endl;
    }

    // Getter for breed
    std::string getBreed() const { return breed; }
};

// Another derived class to demonstrate multiple derived classes
class Cat : public Animal {
private:
    bool isIndoor;

public:
    // Constructor
    Cat(const std::string& catName, int catAge, bool indoor) 
        : Animal(catName, catAge), isIndoor(indoor) {
        std::cout << "Cat constructor called for " << name << std::endl;
    }

    // Destructor
    ~Cat() {
        std::cout << "Cat destructor called for " << name << std::endl;
    }

    // Override the virtual function from base class
    void makeSound() const override {
        std::cout << name << " meows: Meow! Meow!" << std::endl;
    }

    // Additional method specific to Cat
    void purr() const {
        std::cout << name << " purrs contentedly." << std::endl;
    }

    // Getter for isIndoor
    bool getIsIndoor() const { return isIndoor; }
};

// Example usage
int main() {
    std::cout << "=== Creating base class object ===" << std::endl;
    Animal genericAnimal("Generic Animal", 5);
    genericAnimal.makeSound();
    genericAnimal.eat();

    std::cout << "\n=== Creating derived class objects ===" << std::endl;
    Dog myDog("Buddy", 3, "Golden Retriever");
    myDog.makeSound();  // Calls overridden function
    myDog.eat();        // Calls inherited function
    myDog.wagTail();    // Calls derived class function

    std::cout << "\n=== Creating another derived class object ===" << std::endl;
    Cat myCat("Whiskers", 2, true);
    myCat.makeSound();  // Calls overridden function
    myCat.eat();        // Calls inherited function
    myCat.purr();       // Calls derived class function

    std::cout << "\n=== Demonstrating polymorphism ===" << std::endl;
    Animal* animalPtr;

    animalPtr = &myDog;
    animalPtr->makeSound();  // Calls Dog's version

    animalPtr = &myCat;
    animalPtr->makeSound();  // Calls Cat's version

    std::cout << "\n=== Objects going out of scope (destructors called) ===" << std::endl;
    return 0;
}