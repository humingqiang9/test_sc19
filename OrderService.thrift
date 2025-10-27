namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Типы данных для заказа
struct Order {
  1: i64 id,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt,
  8: i64 updatedAt
}

struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

struct CreateOrderRequest {
  1: string customerName,
  2: string customerEmail,
  3: list<OrderItem> items
}

struct GetOrderRequest {
  1: i64 orderId
}

struct UpdateOrderRequest {
  1: i64 orderId,
  2: string status
}

struct OrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

exception OrderException {
  1: string message
}

// Определение сервиса
service OrderService {
  // Создать новый заказ
  OrderResponse createOrder(1: CreateOrderRequest request) throws (1: OrderException ex),
  
  // Получить информацию о заказе
  OrderResponse getOrder(1: GetOrderRequest request) throws (1: OrderException ex),
  
  // Обновить статус заказа
  OrderResponse updateOrder(1: UpdateOrderRequest request) throws (1: OrderException ex),
  
  // Получить все заказы клиента
  list<Order> getCustomerOrders(1: string customerEmail) throws (1: OrderException ex),
  
  // Получить все заказы
  list<Order> getAllOrders() throws (1: OrderException ex)
}