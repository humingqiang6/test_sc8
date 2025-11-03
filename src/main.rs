use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Create a vector and add some elements
    let mut my_vector = Vec::new();
    my_vector.push("Hello");
    my_vector.push("World");
    my_vector.push("Rust");
    my_vector.push("Vector");
    my_vector.push("Example");

    // Display the elements in the vector
    println!("Elements in the vector:");
    for (index, element) in my_vector.iter().enumerate() {
        println!("{}: {}", index, element);
    }

    // Create a filename based on current timestamp
    let start = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let filename = format!("vector_output_{}.txt", start.as_secs());

    // Write the vector elements to the file
    let mut file = File::create(&filename).expect("Unable to create file");
    
    writeln!(file, "Vector contents:").expect("Unable to write to file");
    for (index, element) in my_vector.iter().enumerate() {
        writeln!(file, "{}: {}", index, element).expect("Unable to write to file");
    }

    println!("\nVector saved to file: {}", filename);
}