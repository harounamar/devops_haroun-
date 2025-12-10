# Use Eclipse Temurin JDK 17 (official, actively maintained by Adoptium)
FROM eclipse-temurin:17-jre-alpine

# Set working directory
WORKDIR /app

# Copy the JAR file from Maven build
COPY target/timesheet-devops-1.0.jar app.jar

# Expose the port your app runs on (you used 8082 in earlier attempts)
EXPOSE 8082

# Run the application
ENTRYPOINT ["java", "-jar", "app.jar"]