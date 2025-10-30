// Rust Ownership Demonstration
// This code demonstrates the core concept of ownership in Rust

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile error: value borrowed here after move
    
    println!("s2: {}", s2);
    println!("s1 is no longer valid after the move\n");

    // Example 2: Function ownership transfer
    println!("=== Example 2: Function Ownership Transfer ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3's ownership is moved to the function
    // println!("{}", s3); // This would cause a compile error
    
    let x = 5;
    makes_copy(x); // x is copied (i32 implements Copy trait), so it's still valid
    println!("x is still valid after calling makes_copy: {}", x);
    println!();

    // Example 3: Returning ownership
    println!("=== Example 3: Returning Ownership ===");
    let s4 = String::from("hello");
    let (s5, len) = calculate_length(s4);
    println!("The length of '{}' is {}.", s5, len);
    println!();

    // Example 4: Borrowing (references)
    println!("=== Example 4: Borrowing (References) ===");
    let s6 = String::from("rust");
    let len2 = calculate_length_with_reference(&s6); // Borrowing s6
    println!("The length of '{}' is {}.", s6, len2); // s6 is still valid
    println!();

    // Example 5: Mutable borrowing
    println!("=== Example 5: Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7); // Mutable borrowing
    println!("After modification: {}", s7);
    println!();

    // Example 6: Preventing multiple mutable references
    println!("=== Example 6: Preventing Multiple Mutable References ===");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8; // First mutable reference
        println!("First mutable reference: {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &mut s8; // Now we can create another mutable reference
    println!("Second mutable reference: {}", r2);
    println!();
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("The string '{}' was moved to this function", some_string);
} // some_string goes out of scope and is dropped

// Function that works with a copy (i32 implements Copy trait)
fn makes_copy(some_integer: i32) {
    println!("The integer {} was copied to this function", some_integer);
} // some_integer goes out of scope, but nothing special happens since it's copied

// Function that takes ownership and returns it
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len(); // len() returns the length of a String
    (s, length) // Return both the String and its length
}

// Function that borrows a reference to a String
fn calculate_length_with_reference(s: &String) -> usize {
    s.len() // We can use s here without taking ownership
} // s is just a reference, so nothing is dropped

// Function that mutably borrows a String
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!"); // Append to the string
} // The mutable reference goes out of scope here