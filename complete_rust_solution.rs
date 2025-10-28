// Структура Rust для пользователя с полями имя и возраст
#[derive(Debug)]
struct User {
    name: String,  // поле имя
    age: u32,      // поле возраст
}

// Функция для сохранения пользователя в файл со случайным именем
use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn save_user_to_random_file(user: &User) -> std::io::Result<String> {
    // Генерация случайного (на основе текущего времени) имени файла
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    let filename = format!("user_output_{}.txt", now);
    
    let mut file = File::create(&filename)?;
    
    writeln!(file, "Name: {}", user.name)?;
    writeln!(file, "Age: {}", user.age)?;
    
    Ok(filename)
}

fn main() -> std::io::Result<()> {
    // Создание экземпляра структуры с полями имя и возраст
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    println!("Создан пользователь: {:?}", user);
    
    // Сохранение в файл со случайным именем
    let filename = save_user_to_random_file(&user)?;
    println!("Данные пользователя сохранены в файл: {}", filename);
    
    Ok(())
}