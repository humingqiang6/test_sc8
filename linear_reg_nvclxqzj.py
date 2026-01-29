import tensorflow as tf
import numpy as np

# Generate synthetic data
np.random.seed(42)
X = np.random.rand(100, 1) * 10
y = 2 * X + 1 + np.random.randn(100, 1) * 2

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mse')

# Train the model
model.fit(X, y, epochs=100, verbose=0)

# Save the model
model.save('linear_regression_model.h5')

print("Model trained and saved successfully!")
print(f"Final weights: W={model.layers[0].get_weights()[0][0][0]:.4f}, b={model.layers[0].get_weights()[1][0]:.4f}")
