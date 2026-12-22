FROM eclipse-temurin:17-jre
WORKDIR /app
COPY baloot-server.jar.part1 baloot-server.jar.part2 /app/
RUN cat /app/baloot-server.jar.part1 /app/baloot-server.jar.part2 > /app/baloot-server.jar \
    && rm /app/baloot-server.jar.part1 /app/baloot-server.jar.part2
ENV PORT=8080
EXPOSE 8080
CMD ["java", "-jar", "/app/baloot-server.jar"]
