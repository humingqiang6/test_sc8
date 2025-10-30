use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use serde_json;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };
    
    // Генерируем случайное имя файла
    let random_filename = format!("user_data_{}.json", rand::random::<u32>());
    
    // Сериализуем структуру в JSON
    let json_data = serde_json::to_string(&user).expect("Serialization failed");
    
    // Записываем JSON в файл
    let mut file = File::create(&random_filename).expect("File creation failed");
    file.write_all(json_data.as_bytes()).expect("Write failed");
    
    println!("User data saved to file: {}", random_filename);
}