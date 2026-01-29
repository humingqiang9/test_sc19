namespace java com.example.thrift
namespace py example.thrift

struct User {
  1: required i32 id,
  2: required string username,
  3: optional string email
}

struct Result {
  1: required bool success,
  2: optional string message
}

exception NotFoundException {
  1: required string code,
  2: required string description
}

service UserService {
  User getUser(1: i32 userId) throws (1: NotFoundException notFound),
  list<User> getAllUsers(),
  Result createUser(1: User user),
  Result updateUser(1: User user),
  Result deleteUser(1: i32 userId)
}
