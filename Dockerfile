# Etapa 1: Build de la aplicación con Maven
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Etapa 2: Imagen final con JRE
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copiar el JAR generado
COPY --from=build /app/target/*.jar app.jar

# Puerto configurable
ENV SERVER_PORT=9090
EXPOSE 9090

# Ejecutar la aplicación
ENTRYPOINT ["java", "-jar", "app.jar", "--server.port=${SERVER_PORT}"]
