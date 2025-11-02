import random
import string
import os


def generate_factorial_function():
    """Generate the factorial function code as a string."""
    factorial_code = '''def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result


# Example usage
if __name__ == "__main__":
    print(f"Factorial of 5 is: {factorial(5)}")
    print(f"Factorial of 0 is: {factorial(0)}")
    print(f"Factorial of 1 is: {factorial(1)}")
'''
    return factorial_code


def save_to_random_file():
    """Save the factorial function to a randomly named Python file."""
    # Generate a random filename with 10 random characters
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_name}.py"
    
    # Get the factorial function code
    factorial_code = generate_factorial_function()
    
    # Write the code to the randomly named file
    filepath = os.path.join("/workspace", filename)
    with open(filepath, 'w') as file:
        file.write(factorial_code)
    
    print(f"Factorial function saved to: {filepath}")
    return filepath


if __name__ == "__main__":
    save_to_random_file()