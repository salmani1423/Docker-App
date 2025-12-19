# Use Amazon Corretto 17 as base image
FROM amazoncorretto:17-alpine

# Set working directory inside container
WORKDIR /app

# Copy the JAR file from target directory to container
COPY target/wallet-api.jar app.jar

# Expose port 8080 (default Spring Boot port)
EXPOSE 8080

# Run the application
ENTRYPOINT ["java", "-jar", "app.jar"]
