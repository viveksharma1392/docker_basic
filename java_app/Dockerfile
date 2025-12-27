# Use official OpenJDK 17 image as base
FROM eclipse-temurin:17-jdk
# Set working directory inside container
WORKDIR /app

# Copy the Spring Boot fat jar into the container
COPY target/spring-jwt-docker-1.0-SNAPSHOT.jar app.jar

# Expose the port your Spring Boot app runs on
EXPOSE 8080

# Set the entrypoint to run the jar
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
