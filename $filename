namespace java com.example.orderservice
namespace py order_service

// Определение структуры заказа
struct Order {
  1: i64 id,
  2: string customerName,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string status,
  6: i64 createdAt
}

// Определение структуры элемента заказа
struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Определение исключения для ошибок
exception OrderNotFoundException {
  1: string message
}

exception InvalidOrderException {
  1: string message
}

// Определение сервиса
service OrderService {
  // Создание нового заказа
  i64 createOrder(1: Order order) throws (1: InvalidOrderException e),
  
  // Получение заказа по ID
  Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
  
  // Обновление статуса заказа
  void updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException e),
  
  // Получение всех заказов клиента
  list<Order> getOrdersByCustomer(1: string customerName),
  
  // Удаление заказа
  void deleteOrder(1: i64 orderId) throws (1: OrderNotFoundException e)
}