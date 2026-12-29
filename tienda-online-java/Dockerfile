# --- Etapa 1: compilar el WAR con Maven ---
FROM maven:3.9-eclipse-temurin-11 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -q -DskipTests package

# --- Etapa 2: desplegar en Tomcat ---
# Se requiere Tomcat 10+ porque el proyecto usa la API jakarta.servlet (namespace jakarta.*)
FROM tomcat:10.1-jdk11-temurin
COPY --from=build /app/target/tienda.war /usr/local/tomcat/webapps/tienda.war

EXPOSE 8080
