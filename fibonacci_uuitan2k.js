/**
 * Generates and outputs the Fibonacci sequence up to n terms
 * @param {number} n - The number of terms in the Fibonacci sequence to generate
 */
function fibonacciSequence(n) {
    if (n <= 0) {
        console.log("Number of terms must be greater than 0");
        return [];
    } else if (n === 1) {
        console.log([0]);
        return [0];
    } else if (n === 2) {
        console.log([0, 1]);
        return [0, 1];
    }

    const sequence = [0, 1];
    
    for (let i = 2; i < n; i++) {
        const nextTerm = sequence[i - 1] + sequence[i - 2];
        sequence.push(nextTerm);
    }
    
    console.log(sequence);
    return sequence;
}

// Example usage:
// fibonacciSequence(10); // Output: [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]fibonacciSequence(10);
