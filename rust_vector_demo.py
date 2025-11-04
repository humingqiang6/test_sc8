import json
import random
import string

def generate_random_filename(length=10, extension="json"):
    """Generate a random filename with the given length and extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=length))
    return f"{random_string}.{extension}"

def main():
    # Create a list (vector) and add elements
    my_vector = []
    my_vector.append("Hello")
    my_vector.append("World")
    my_vector.append("Rust")
    my_vector.append("Vector")
    my_vector.append("Example")

    # Display the elements
    print("Vector elements:")
    for index, element in enumerate(my_vector):
        print(f"  {index}: {element}")

    # Generate a random filename
    random_filename = generate_random_filename()

    # Save the vector to a file with the random name
    with open(random_filename, 'w') as file:
        json.dump({"elements": my_vector}, file)

    print(f"\nVector saved to file: {random_filename}")

if __name__ == "__main__":
    main()