#!/bin/bash

# Exit immediately if a command fails
set -e

# 1️⃣ Build Spring Boot jar
echo "Building Spring Boot application..."
mvn clean package

# 2️⃣ Build Docker image
echo "Building Docker image..."
docker build -t spring-app .

# 3️⃣ Optional: Run container (remove this if you just want to build)
# echo "Running Docker container..."
# docker run -d \
#   --name spring-app \
#   -p 8080:8080 \
#   --network my-network \
#   -e SPRING_DATASOURCE_URL=jdbc:sqlserver://mssql-container:1433;databaseName=AppDb \
#   -e SPRING_DATASOURCE_USERNAME=SA \
#   -e SPRING_DATASOURCE_PASSWORD=FebCompany@123 \
#   spring-app

echo "Build complete! Docker image 'spring-app' is ready."
