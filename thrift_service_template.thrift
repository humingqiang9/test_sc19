// Definição de um serviço Thrift com métodos de RPC
namespace java com.example.thrift
namespace py example.thrift

// Definição de tipos
struct User {
  1: i32 id,
  2: string name,
  3: string email
}

struct Request {
  1: string operation,
  2: map<string, string> params
}

struct Response {
  1: bool success,
  2: string message,
  3: string data
}

// Exceção personalizada
exception ServiceException {
  1: string message,
  2: i32 code
}

// Definição do serviço
service ExampleService {
  // Método simples de teste
  string ping(),
  
  // Método para obter usuário por ID
  User getUser(1: i32 userId) throws (1: ServiceException ex),
  
  // Método para criar novo usuário
  bool createUser(1: User user) throws (1: ServiceException ex),
  
  // Método para atualizar usuário
  bool updateUser(1: User user) throws (1: ServiceException ex),
  
  // Método para deletar usuário
  bool deleteUser(1: i32 userId) throws (1: ServiceException ex),
  
  // Método para processar requisição genérica
  Response processRequest(1: Request request) throws (1: ServiceException ex),
  
  // Método que retorna lista de usuários
  list<User> getAllUsers() throws (1: ServiceException ex)
}