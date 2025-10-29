// F# program to process a list of numbers

// Function to calculate the sum of a list
let sumList lst = List.sum lst

// Function to calculate the average of a list
let averageList lst = 
    if List.isEmpty lst then 0.0
    else 
        let sum = float (sumList lst)
        sum / float (List.length lst)

// Function to find the maximum value in a list
let maxList lst = 
    if List.isEmpty lst then None
    else Some (List.max lst)

// Function to find the minimum value in a list
let minList lst = 
    if List.isEmpty lst then None
    else Some (List.min lst)

// Function to square each number in the list
let squareList lst = List.map (fun x -> x * x) lst

// Function to filter even numbers
let evenNumbers lst = List.filter (fun x -> x % 2 = 0) lst

// Test data
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the list
printfn "Original list: %A" numbers
printfn "Sum: %d" (sumList numbers)
printfn "Average: %.2f" (averageList numbers)
printfn "Maximum: %A" (maxList numbers)
printfn "Minimum: %A" (minList numbers)
printfn "Squared list: %A" (squareList numbers)
printfn "Even numbers: %A" (evenNumbers numbers)

// Additional processing: filter numbers greater than average
let avg = averageList numbers
let aboveAverage = List.filter (fun x -> float x > avg) numbers
printfn "Numbers above average: %A" aboveAverage