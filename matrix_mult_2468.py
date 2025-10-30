import numpy as np

def main():
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)
    matrix_b = np.random.rand(4, 2)
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of A * B (3x2):")
    print(result)
    
    # Also demonstrate using the @ operator
    result2 = matrix_a @ matrix_b
    print("\nResult using @ operator:")
    print(result2)
    
    # Verify they are the same
    print("\nAre the results equal?", np.allclose(result, result2))

if __name__ == "__main__":
    main()