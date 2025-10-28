// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    println!("Создан пользователь: {} с возрастом {}", user.name, user.age);
    
    // Сохранение в файл (в формате JSON для простоты)
    use std::fs::File;
    use std::io::Write;
    
    let user_data = format!("{{\"name\":\"{}\",\"age\":{}}}", user.name, user.age);
    let mut file = File::create("user_data.json").expect("Не удалось создать файл");
    file.write_all(user_data.as_bytes()).expect("Не удалось записать в файл");
    
    println!("Данные пользователя сохранены в файл user_data.json");
}