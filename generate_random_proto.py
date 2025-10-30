import os
import random
import string

def generate_random_filename(extension=".proto"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Define the Protocol Buffers service content
    proto_content = '''syntax = "proto3";

package profile;

// Service definition for profile management
service ProfileService {
  // Get a user profile by ID
  rpc GetProfile(GetProfileRequest) returns (GetProfileResponse);
}

// Request message for getting a profile
message GetProfileRequest {
  string user_id = 1;
}

// Response message containing the user profile
message GetProfileResponse {
  Profile profile = 1;
  bool success = 2;
  string message = 3;
}

// Profile message definition
message Profile {
  string id = 1;
  string username = 2;
  string email = 3;
  string first_name = 4;
  string last_name = 5;
  int32 age = 6;
  string bio = 7;
  string avatar_url = 8;
  repeated string interests = 9;
  int64 created_at = 10;
  int64 updated_at = 11;
}'''

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the content to the random filename
    with open(random_filename, 'w') as f:
        f.write(proto_content)
    
    print(f"Protocol Buffers service saved to: {random_filename}")

if __name__ == "__main__":
    main()