# Dockerfile du devoir : il contient volontairement plusieurs erreurs et mauvaises pratiques.

FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY . .
RUN mvn -B -q dependency:go-offline
RUN mvn -B -q package -DskipTests

FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/target/todo-api-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8028
RUN adduser -D u-diordieng5800
USER u-diordieng5800
ENTRYPOINT ["java", "-jar", "app.jar"]