/**
 * Generates the Fibonacci sequence up to n terms
 * @param {number} n - Number of terms in the sequence
 * @returns {number[]} - Array containing the Fibonacci sequence
 */
function fibonacciSequence(n) {
    if (n <= 0) {
        return [];
    } else if (n === 1) {
        return [0];
    } else if (n === 2) {
        return [0, 1];
    }

    const sequence = [0, 1];
    
    for (let i = 2; i < n; i++) {
        sequence[i] = sequence[i - 1] + sequence[i - 2];
    }
    
    return sequence;
}

// Example usage:
const n = 10; // Change this to get more or fewer terms
console.log(`Fibonacci sequence up to ${n} terms:`, fibonacciSequence(n));

// Export the function for use in other files (if using Node.js modules)
if (typeof module !== 'undefined' && module.exports) {
    module.exports = fibonacciSequence;
}