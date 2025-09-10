# Stage 1: Build the application using Maven
FROM maven:3.9.11-amazoncorretto-21 AS build

WORKDIR /app

# Copy pom.xml first to leverage Docker cache for dependencies
COPY . .

# Package the application (skip tests for faster image build)
RUN mvn package

# Stage 2: Create the final lightweight image
FROM amazoncorretto:21

WORKDIR /app

# Copy only the built JAR file from the build stage
COPY --from=build /app/target/*.jar app.jar

# Command to run the application
CMD ["java", "-jar", "app.jar"]
