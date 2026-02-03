FROM maven:3.8-openjdk-11 AS builder
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=builder /app/target/interview-api-1.0.0.jar .
EXPOSE 8080
ENV JAVA_OPTS="-Xmx256m"
CMD ["java", "-jar", "interview-api-1.0.0.jar"]