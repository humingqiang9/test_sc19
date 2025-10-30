import random
import string

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_name}.py"

# Create the content for the model file
model_code = '''import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,))  # Example: 784 input features, 10 neurons in dense layer
])

# Display model summary
model.summary()

# You can compile the model if needed
# model.compile(optimizer='adam', loss='sparse_categorical_crossentropy', metrics=['accuracy'])
'''

# Write the model code to the randomly named file
with open(filename, 'w') as f:
    f.write(model_code)

print(f"Keras model with one dense layer saved to {filename}")