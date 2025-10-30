// Define an enum to demonstrate match usage
#[derive(Debug)]
enum Message {
    Quit,
    Move { x: i32, y: i32 },
    Write(String),
    ChangeColor(i32, i32, i32),
}

// Function that handles different enum values using match
fn handle_message(msg: Message) -> String {
    match msg {
        Message::Quit => {
            "Quitting the application".to_string()
        }
        Message::Move { x, y } => {
            format!("Moving to position ({}, {})", x, y)
        }
        Message::Write(text) => {
            format!("Writing text: '{}'", text)
        }
        Message::ChangeColor(r, g, b) => {
            format!("Changing color to RGB({}, {}, {})", r, g, b)
        }
    }
}

// Another example with a simple enum
#[derive(Debug)]
enum Coin {
    Penny,
    Nickel,
    Dime,
    Quarter,
}

fn value_in_cents(coin: Coin) -> u8 {
    match coin {
        Coin::Penny => 1,
        Coin::Nickel => 5,
        Coin::Dime => 10,
        Coin::Quarter => 25,
    }
}

fn main() {
    // Example 1: Handling different message types
    let messages = vec![
        Message::Quit,
        Message::Move { x: 10, y: 20 },
        Message::Write("Hello, Rust!".to_string()),
        Message::ChangeColor(255, 128, 0),
    ];

    println!("=== Message Handling Examples ===");
    for msg in messages {
        println!("{:?}: {}", msg, handle_message(msg));
    }

    // Example 2: Coin values
    println!("\n=== Coin Value Examples ===");
    println!("Penny: {} cents", value_in_cents(Coin::Penny));
    println!("Nickel: {} cents", value_in_cents(Coin::Nickel));
    println!("Dime: {} cents", value_in_cents(Coin::Dime));
    println!("Quarter: {} cents", value_in_cents(Coin::Quarter));

    // Example 3: Using match with Option<T>
    let some_number = Some(5);
    let no_number: Option<i32> = None;

    println!("\n=== Option<T> Examples ===");
    match some_number {
        Some(n) => println!("Got a number: {}", n),
        None => println!("Got no number"),
    }

    match no_number {
        Some(n) => println!("Got a number: {}", n),
        None => println!("Got no number"),
    }

    // Example 4: Match with ranges
    let dice_roll = 9;
    println!("\n=== Dice Roll Example ===");
    match dice_roll {
        3 => println!("You rolled a 3! Special prize!"),
        7 => println!("You rolled a 7! Try again!"),
        other => println!("You rolled a {}. That's not special.", other),
    }
}