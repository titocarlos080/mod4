# Etapa 1: build de la aplicación con Maven
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Etapa 2: imagen final con JDK
FROM eclipse-temurin:17-jdk-alpine
WORKDIR /app

# Copiar el JAR generado
COPY --from=build /app/target/*.jar app.jar

# Cambiar puerto interno de Spring Boot (si no está configurado en application.properties)
ENV SERVER_PORT=9090

EXPOSE 9090

# Ejecutar la aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]
