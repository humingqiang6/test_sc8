use std::fs::File;
use std::io::Write;
use serde::{Deserialize, Serialize};
use rand::{distributions::Alphanumeric, Rng};

#[derive(Debug, Serialize, Deserialize)]
struct User {
    name: String,
    age: u32,
}

impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }

    fn save_to_random_file(&self) -> std::io::Result<()> {
        // Generate a random file name
        let random_name: String = rand::thread_rng()
            .sample_iter(&Alphanumeric)
            .take(10)
            .map(char::from)
            .collect();
        
        let filename = format!("user_data_{}.json", random_name);
        
        // Serialize the user struct to JSON
        let json_data = serde_json::to_string(self).unwrap();
        
        // Write to the file
        let mut file = File::create(&filename)?;
        file.write_all(json_data.as_bytes())?;
        
        println!("User data saved to: {}", filename);
        Ok(())
    }
}

fn main() {
    // Create a new user
    let user = User::new("Alice".to_string(), 30);
    
    // Save to a file with random name
    match user.save_to_random_file() {
        Ok(()) => println!("Successfully saved user data!"),
        Err(e) => eprintln!("Error saving user data: {}", e),
    }
}