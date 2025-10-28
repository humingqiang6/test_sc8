use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

/// Структура пользователя с полями имя и возраст
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

impl User {
    /// Создает нового пользователя с заданными именем и возрастом
    fn new(name: &str, age: u32) -> Self {
        User {
            name: name.to_string(),
            age,
        }
    }
    
    /// Сохраняет данные пользователя в файл со случайным именем
    fn save_to_random_file(&self) -> std::io::Result<String> {
        // Генерация случайного (на основе текущего времени) имени файла
        let now = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .expect("Time went backwards")
            .as_nanos();
        let filename = format!("user_data_{}.txt", now);
        
        let mut file = File::create(&filename)?;
        
        writeln!(file, "Name: {}", self.name)?;
        writeln!(file, "Age: {}", self.age)?;
        
        Ok(filename)
    }
}

fn main() -> std::io::Result<()> {
    // Создание экземпляра структуры
    let user = User::new("John Doe", 30);
    println!("Created user: {:?}", user);
    
    // Сохранение в файл со случайным именем
    let filename = user.save_to_random_file()?;
    println!("User data saved to file: {}", filename);
    
    Ok(())
}