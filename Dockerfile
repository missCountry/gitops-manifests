# ==========================================
# Етап 1: Збирання (Builder stage)
# ==========================================
FROM maven:3.9.6-eclipse-temurin-17 AS builder
WORKDIR /app

# Спочатку копіюємо лише pom.xml, щоб Docker закешував шар із залежностями
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Копіюємо вихідний код і збираємо проєкт
COPY src ./src
RUN mvn clean package -DskipTests

# ==========================================
# Етап 2: Виконання (Runtime stage)
# ==========================================
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Запуск не від root
RUN addgroup -S springgroup && adduser -S springuser -G springgroup
USER springuser:springgroup

# Копіюємо лише готовий .jar з першого етапу
COPY --from=builder /app/target/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
