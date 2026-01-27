// Rust 所有权概念演示

fn main() {
    // 1. 所有权的基本规则
    println!("=== 所有权基本规则 ===");
    
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // 2. 移动语义（Move）
    println!("\n=== 移动语义 ===");
    let s2 = s1;  // s1 的所有权被移动到 s2
    // println!("s1: {}", s1);  // 这行会报错，因为 s1 已经失效
    
    println!("s2: {}", s2);
    
    // 3. 复制语义（Copy）
    println!("\n=== 复制语义 ===");
    let x = 5;
    let y = x;  // i32 实现了 Copy trait，所以是复制而非移动
    println!("x: {}, y: {}", x, y);  // x 仍然有效
    
    // 4. 借用（Borrowing）
    println!("\n=== 借用 ===");
    let s3 = String::from("world");
    let len = calculate_length(&s3);  // 不可变借用
    println!("字符串 '{}' 的长度是: {}", s3, len);
    
    // 5. 可变借用
    println!("\n=== 可变借用 ===");
    let mut s4 = String::from("hello");
    change_string(&mut s4);  // 可变借用
    println!("修改后的字符串: {}", s4);
    
    // 6. 悬垂引用（Dangling Reference）- 注释掉的示例
    println!("\n=== 悬垂引用示例（已注释）===");
    println!("以下代码会导致编译错误：");
    println!("let reference_to_nothing = dangle();");
    
    // 7. 切片（Slice）- 另一种借用形式
    println!("\n=== 切片 ===");
    let s5 = String::from("Hello world");
    let hello = &s5[0..5];
    let world = &s5[6..11];
    println!("切片1: '{}', 切片2: '{}'", hello, world);
}

// 函数获取字符串的长度（通过不可变引用）
fn calculate_length(s: &String) -> usize {
    s.len()
}

// 函数修改字符串（通过可变引用）
fn change_string(s: &mut String) {
    s.push_str("!");
}

// 返回悬垂引用的函数（编译不通过）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // 错误：返回局部变量的引用
// }