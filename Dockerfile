# TODO: Add base image (e.g., python:3.9-slim)
# TODO: Set working directory
# TODO: Copy code and requirements
# TODO: Install requirements
# TODO: Define CMD to run app.py


# Use an official Python image as the base
FROM python:3.9-slim

# Set the working directory in the container
WORKDIR /app

# Copy the requirements file first (for better caching)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Define the command to run your app
CMD ["python", "app.py"]
