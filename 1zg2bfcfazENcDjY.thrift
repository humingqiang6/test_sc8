// Thrift service definition example
namespace py thrift_service
namespace java thrift_service
namespace js thrift_service

// Define a simple data structure
struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: bool active = true
}

struct Result {
  1: bool success,
  2: string message
}

// Define the service with RPC methods
service UserService {
  // Create a new user
  User createUser(1: string name, 2: string email),
  
  // Get user by ID
  User getUser(1: i32 id),
  
  // Update user information
  Result updateUser(1: i32 id, 2: string name, 3: string email),
  
  // Delete user
  Result deleteUser(1: i32 id),
  
  // Get all users
  list<User> getAllUsers(),
  
  // Health check method
  bool ping(),
  
  // Batch operations
  list<User> getUsersByIds(1: list<i32> ids)
}