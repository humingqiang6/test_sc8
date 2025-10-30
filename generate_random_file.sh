#!/bin/bash

# Compile and run the Rust code, saving output to a file with random name
if command -v rustc &> /dev/null; then
    # Compile the Rust file
    rustc enum_match_example.rs -o enum_match_example
    
    # Generate random filename
    random_filename=$(mktemp --suffix=.txt)
    
    # Run the program and save output to the random filename
    ./enum_match_example > "$random_filename"
    
    echo "Rust program output saved to: $random_filename"
    
    # Show the contents of the file
    echo "Contents of $random_filename:"
    cat "$random_filename"
else
    echo "Rust compiler not found. Please install Rust to run this example."
    exit 1
fi