namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Типы данных для заказа
struct Order {
    1: i64 id,
    2: string customer_name,
    3: string customer_email,
    4: list<OrderItem> items,
    5: double total_amount,
    6: string status,
    7: i64 created_at
}

struct OrderItem {
    1: i64 product_id,
    2: string product_name,
    3: i32 quantity,
    4: double price
}

struct CreateOrderRequest {
    1: string customer_name,
    2: string customer_email,
    3: list<OrderItem> items
}

struct GetOrderRequest {
    1: i64 order_id
}

struct UpdateOrderRequest {
    1: i64 order_id,
    2: string status
}

struct OrderResponse {
    1: bool success,
    2: string message,
    3: optional Order order
}

// Определение сервиса
service OrderService {
    // Создать новый заказ
    OrderResponse createOrder(1: CreateOrderRequest request),
    
    // Получить информацию о заказе
    OrderResponse getOrder(1: GetOrderRequest request),
    
    // Обновить статус заказа
    OrderResponse updateOrder(1: UpdateOrderRequest request),
    
    // Получить все заказы клиента
    list<Order> getOrdersByCustomer(1: string customer_email),
    
    // Получить все заказы
    list<Order> getAllOrders()
}