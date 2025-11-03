import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
# First create the model
model = keras.Sequential()

# Add input layer separately to avoid the input_shape issue
model.add(layers.Input(shape=(5,)))
model.add(layers.Dense(10, activation='relu'))  # 10 neurons in dense layer

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

print("Keras model with one dense layer created successfully!")
print("Model input shape:", model.input_shape)
print("Model output shape:", model.output_shape)