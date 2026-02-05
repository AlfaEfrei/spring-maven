FROM eclipse-temurin:17-jre

# Création d’un utilisateur non-root
RUN useradd -m appuser
WORKDIR /app

# Copie du JAR
COPY target/demo-github-0.0.1-SNAPSHOT.jar app.jar

# Droits
RUN chown -R appuser:appuser /app
USER appuser

EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]
