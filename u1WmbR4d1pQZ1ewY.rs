// Определение структуры пользователя
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры пользователя
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };

    println!("Пользователь: {}, возраст: {}", user.name, user.age);
}