use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};
use serde::{Deserialize, Serialize};
use std::fs::File;
use std::io::Write;

#[derive(Serialize, Deserialize, Debug)]
struct VectorData {
    elements: Vec<String>,
}

fn main() {
    // Create a vector and add elements
    let mut my_vector: Vec<String> = Vec::new();
    my_vector.push("Hello".to_string());
    my_vector.push("World".to_string());
    my_vector.push("Rust".to_string());
    my_vector.push("Vector".to_string());
    my_vector.push("Example".to_string());

    // Display the elements
    println!("Vector elements:");
    for (index, element) in my_vector.iter().enumerate() {
        println!("  {}: {}", index, element);
    }

    // Generate a random filename
    let random_filename: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect::<String>()
        + ".json";

    // Save the vector to a file with the random name
    let vector_data = VectorData {
        elements: my_vector.clone(),
    };

    let serialized = serde_json::to_string(&vector_data).unwrap();
    let mut file = File::create(&random_filename).unwrap();
    file.write_all(serialized.as_bytes()).unwrap();

    println!("\nVector saved to file: {}", random_filename);
}