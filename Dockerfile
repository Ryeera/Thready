# Stage 1: Build
FROM maven:3.9-eclipse-temurin-25 AS builder
WORKDIR /app
COPY ["Discord - Thready/pom.xml", "."]
RUN mvn dependency:go-offline -B
COPY ["Discord - Thready/src", "./src"]
RUN mvn package -DskipTests -B

# Stage 2: Run
FROM eclipse-temurin:25-jre-alpine
WORKDIR /app
COPY --from=builder /app/target/*.jar thready.jar
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /docker-entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
