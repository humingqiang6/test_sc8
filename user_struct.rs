#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    println!("Created user: {:?}", user);
    
    // Генерация случайного имени файла и сохранение данных
    save_user_to_random_file(&user);
}

fn save_user_to_random_file(user: &User) {
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};
    
    // Генерация случайного (на основе времени) имени файла
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    let filename = format!("user_data_{}.txt", now);
    
    let mut file = File::create(&filename)
        .expect("Unable to create file");
    
    writeln!(file, "Name: {}", user.name)
        .expect("Unable to write name");
    writeln!(file, "Age: {}", user.age)
        .expect("Unable to write age");
    
    println!("User data saved to file: {}", filename);
}