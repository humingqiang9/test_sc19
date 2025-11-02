import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network model for binary classification using PyTorch.
    """
    def __init__(self, input_size, hidden_sizes=[64, 32], dropout_rate=0.2):
        """
        Initialize the neural network.
        
        Args:
            input_size (int): Number of input features
            hidden_sizes (list): List of hidden layer sizes
            dropout_rate (float): Dropout rate for regularization
        """
        super(BinaryClassifier, self).__init__()
        
        layers = []
        prev_size = input_size
        
        # Create hidden layers
        for hidden_size in hidden_sizes:
            layers.append(nn.Linear(prev_size, hidden_size))
            layers.append(nn.ReLU())
            layers.append(nn.Dropout(dropout_rate))
            prev_size = hidden_size
        
        # Output layer for binary classification
        layers.append(nn.Linear(prev_size, 1))
        layers.append(nn.Sigmoid())  # Sigmoid for binary classification output
        
        self.network = nn.Sequential(*layers)
    
    def forward(self, x):
        """
        Forward pass of the neural network.
        
        Args:
            x (torch.Tensor): Input tensor
            
        Returns:
            torch.Tensor: Output tensor (probability of positive class)
        """
        return self.network(x)

# Example usage
if __name__ == "__main__":
    # Example: Create a model for 10 input features
    model = BinaryClassifier(input_size=10, hidden_sizes=[64, 32, 16], dropout_rate=0.3)
    
    # Print model architecture
    print(model)
    
    # Example forward pass with random data
    sample_input = torch.randn(32, 10)  # Batch of 32 samples with 10 features each
    output = model(sample_input)
    print(f"Input shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Sample output: {output[:5].flatten()}")  # First 5 predictions