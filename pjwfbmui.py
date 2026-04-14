import keras

model = keras.Sequential([
    keras.layers.Dense(units=64, activation='relu', input_shape=(10,))
])

model.compile(optimizer='adam', loss='mse')
