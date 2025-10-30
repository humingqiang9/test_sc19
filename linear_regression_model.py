import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2.5 * X + 1.0 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    return X, y

# Generate training data
X_train, y_train = generate_data(1000)

# Build a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=50, verbose=1, validation_split=0.2)

# Print final loss
print(f"Final training loss: {history.history['loss'][-1]:.4f}")
print(f"Final validation loss: {history.history['val_loss'][-1]:.4f}")

# Test the model
X_test, y_test = generate_data(100)
predictions = model.predict(X_test)
print(f"Sample prediction vs actual: {predictions[0][0]:.4f} vs {y_test[0][0]:.4f}")

# Save the model
model.save('linear_regression_trained_model.h5')
print("Model saved as 'linear_regression_trained_model.h5'")

# Print model summary
print("\nModel Summary:")
model.summary()