```dockerfile
# Stage 1: Build application
FROM maven:3.8.5-openjdk-8-slim AS build

WORKDIR /app

COPY pom.xml .
RUN mvn dependency:go-offline -B

COPY src ./src

RUN mvn clean package -DskipTests

# Stage 2: Run application
FROM eclipse-temurin:8-jre

WORKDIR /opt/app

COPY --from=build /app/target/spring-boot-mongo-1.0.jar app.jar

EXPOSE 8080

CMD ["java", "-jar", "app.jar"]
```
