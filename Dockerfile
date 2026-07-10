# Build
FROM gradle:9.4.1-jdk25 AS build

WORKDIR /app

COPY . .

RUN gradle clean build -x test

# Runtime
FROM eclipse-temurin:25-jdk

WORKDIR /app

COPY --from=build /app/build/libs/*.jar app.jar

EXPOSE 8081

ENTRYPOINT ["java", "-jar", "app.jar"]