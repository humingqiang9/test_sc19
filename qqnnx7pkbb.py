import tensorflow as tf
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
