import numpy as np

def perform_matrix_multiplication():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("Matrix Multiplication using NumPy")
    print("="*35)
    
    # Create two random matrices
    matrix_a = np.random.randint(1, 10, size=(3, 3))
    matrix_b = np.random.randint(1, 10, size=(3, 3))
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication using @ operator
    result = matrix_a @ matrix_b
    print("\nResult of A @ B:")
    print(result)
    
    # Alternative method using np.dot()
    result_dot = np.dot(matrix_a, matrix_b)
    print("\nResult using np.dot():")
    print(result_dot)
    
    # Verify both methods give same result
    print(f"\nBoth methods give same result: {np.array_equal(result, result_dot)}")

if __name__ == "__main__":
    perform_matrix_multiplication()