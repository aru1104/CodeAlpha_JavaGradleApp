FROM gradle:8.14-jdk21 AS build
WORKDIR /src
COPY . .
RUN gradle installDist --no-daemon

FROM eclipse-temurin:21-jre
COPY --from=build /src/build/install/codealpha-java-app /app
USER 10001
EXPOSE 8080
ENTRYPOINT ["/app/bin/codealpha-java-app"]
