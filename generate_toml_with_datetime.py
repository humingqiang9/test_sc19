import toml
import datetime
import random
import string
import os

# Create a configuration dictionary with datetime values
config = {
    "configuration": {
        "setup_time": datetime.datetime.now().isoformat(),
        "last_updated": datetime.datetime.now().isoformat(),
        "timestamps": {
            "created": datetime.datetime.now().isoformat(),
            "modified": datetime.datetime.now().isoformat()
        }
    }
}

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".toml"

# Write the configuration to the TOML file
with open(random_filename, 'w') as f:
    toml.dump(config, f)

print(f"Created TOML file with datetime values: {random_filename}")
print(f"File contents:\n{toml.dumps(config)}")