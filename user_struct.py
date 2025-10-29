import json
import random
import string

class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def save_to_random_file(self):
        # Generate a random file name
        random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        filename = f"user_data_{random_name}.json"
        
        # Save user data to the file
        with open(filename, 'w') as file:
            json.dump({"name": self.name, "age": self.age}, file)
        
        print(f"User data saved to: {filename}")
        return filename

# Create a user instance
user = User("Alice", 30)

# Save to a file with random name
filename = user.save_to_random_file()
print(f"Successfully saved user data to {filename}!")