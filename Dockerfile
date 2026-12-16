FROM eclipse-temurin:17-jre
WORKDIR /app
COPY baloot-server.jar /app/baloot-server.jar
ENV PORT=8080
EXPOSE 8080
CMD ["java", "-jar", "/app/baloot-server.jar"]
