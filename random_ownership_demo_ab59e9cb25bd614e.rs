// Rust Ownership Demonstration
// This code shows how Rust's ownership system works with examples

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);

    // Example 2: Ownership with functions
    println!("\n2. Ownership with functions:");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5;
    make_copy(x); // x is copied (not moved) because it's an integer
    println!("x is still valid after make_copy: {}", x);

    // Example 3: Functions that return values and transfer ownership
    println!("\n3. Functions returning values:");
    let s4 = String::from("hello");
    let s5 = takes_and_gives_back(s4); // s4 is moved to the function, which returns it
    // s4 is no longer valid here
    println!("s5 = {}", s5);

    // Example 4: References and borrowing
    println!("\n4. References and borrowing:");
    let s6 = String::from("hello");
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid

    // Example 5: Mutable references
    println!("\n5. Mutable references:");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7); // Pass a mutable reference
    println!("After change: {}", s7);

    // Example 6: Preventing multiple mutable references
    println!("\n6. Preventing multiple mutable references:");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8; // First mutable reference
        println!("Inside scope with r1: {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &mut s8; // Now we can create another mutable reference
    println!("After scope with r2: {}", r2);

    // Example 7: Mixing mutable and immutable references
    println!("\n7. Mixing mutable and immutable references:");
    let mut s9 = String::from("hello");
    let r3 = &s9; // immutable reference
    let r4 = &s9; // immutable reference
    println!("r3: {}, r4: {}", r3, r4);
    
    let r5 = &mut s9; // mutable reference - this is okay since r3 and r4 are no longer used
    println!("r5: {}", r5);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (not move) because the parameter is Copy type
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but nothing special happens because i32 is Copy
}

// Function that takes a String and returns one
fn takes_and_gives_back(a_string: String) -> String {
    a_string // a_string is returned and moves to the calling function
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't own the value, nothing happens

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}