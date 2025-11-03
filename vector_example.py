import random
import string
import time

def generate_random_filename():
    """Generate a random filename with a timestamp"""
    timestamp = int(time.time())
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"vector_output_{timestamp}_{random_string}.txt"

def main():
    # Create a list (vector) and add elements
    my_vector = []
    my_vector.append("Hello")
    my_vector.append("World")
    my_vector.append("Rust")
    my_vector.append("Vector")
    my_vector.append("Example")

    # Display the elements in the vector
    print("Elements in the vector:")
    for index, element in enumerate(my_vector):
        print(f"{index}: {element}")

    # Generate a random filename
    filename = generate_random_filename()

    # Write the vector elements to the file
    with open(filename, 'w') as file:
        file.write("Vector contents:\n")
        for index, element in enumerate(my_vector):
            file.write(f"{index}: {element}\n")

    print(f"\nVector saved to file: {filename}")

if __name__ == "__main__":
    main()