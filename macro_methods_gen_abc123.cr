# Macro to generate getter and setter methods for specified instance variables
macro define_accessors(*names)
  {% for name in names %}
    def {{name.id}}
      @{{name.id}}
    end

    def {{name.id}}=(value)
      @{{name.id}} = value
    end
  {% end %} 
end

# Example class using the macro
class Person
  @name : String = ""
  @age : Int32 = 0
  @email : String = ""
  
  define_accessors name, age, email
end

# Create an instance and test the generated methods
person = Person.new
person.name = "John Doe"
person.age = 30
person.email = "john@example.com"

puts "Name: #{person.name}"
puts "Age: #{person.age}"
puts "Email: #{person.email}"

# Another example with a different macro that generates multiple method types
macro define_crud_methods(entity)
  def create_{{entity.id}}(data)
    puts "Creating {{entity.id}} with data: #{data}"
  end

  def read_{{entity.id}}(id)
    puts "Reading {{entity.id}} with id: #{id}"
  end

  def update_{{entity.id}}(id, data)
    puts "Updating {{entity.id}} with id: #{id}, data: #{data}"
  end

  def delete_{{entity.id}}(id)
    puts "Deleting {{entity.id}} with id: #{id}"
  end
end

class DataManager
  define_crud_methods(user)
  define_crud_methods(product)
end

# Test the generated CRUD methods
dm = DataManager.new
dm.create_user("John")
dm.read_user(123)
dm.update_user(123, "Updated data")
dm.delete_user(123)

dm.create_product("Laptop")
dm.read_product(456)
dm.update_product(456, "Updated product")
dm.delete_product(456)