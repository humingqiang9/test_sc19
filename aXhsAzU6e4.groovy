// Groovy closure for filtering a list
filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Example usage:
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Original list: ${numbers}"
println "Even numbers: ${evenNumbers}"

// Another example - filter strings by length
words = ["apple", "cat", "elephant", "dog", "hippopotamus"]
longWords = filterClosure(words) { it.length() > 5 }
println "Words with length > 5: ${longWords}"

