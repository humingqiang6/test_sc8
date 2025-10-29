use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

struct User {
    name: String,
    age: u32,
}

impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }

    fn save_to_random_file(&self) -> std::io::Result<()> {
        // Generate a "random" file name using current time in microseconds
        let start = SystemTime::now();
        let since_the_epoch = start.duration_since(UNIX_EPOCH)
            .expect("Time went backwards");
        let micros = since_the_epoch.as_micros();
        
        let filename = format!("user_data_{}.txt", micros);
        
        // Write user data to the file
        let mut file = File::create(&filename)?;
        writeln!(file, "Name: {}", self.name)?;
        writeln!(file, "Age: {}", self.age)?;
        
        println!("User data saved to: {}", filename);
        Ok(())
    }
}

fn main() {
    // Create a new user
    let user = User::new("Alice".to_string(), 30);
    
    // Save to a file with "random" name
    match user.save_to_random_file() {
        Ok(()) => println!("Successfully saved user data!"),
        Err(e) => eprintln!("Error saving user data: {}", e),
    }
}