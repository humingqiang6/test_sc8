/// Структура, представляющая пользователя
#[derive(Debug, Clone)]
pub struct User {
    /// Имя пользователя
    pub name: String,
    /// Возраст пользователя
    pub age: u32,
}

impl User {
    /// Создает нового пользователя с заданными именем и возрастом
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

// Пример использования структуры
fn main() {
    let user = User::new("Alice".to_string(), 25);
    println!("User: {}, Age: {}", user.name, user.age);
}