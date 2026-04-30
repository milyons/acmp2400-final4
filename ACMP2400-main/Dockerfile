# Use a Python 3.11 base image
FROM python:3.11-slim

# Create a directory for our app inside the container
WORKDIR /app

# Copy the requirements file and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy all the project files into the container
COPY . .

# Django runs on port 8000 by default
EXPOSE 8000

# The command to start the Django application
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]