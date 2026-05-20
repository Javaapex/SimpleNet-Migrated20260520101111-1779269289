FROM maven:3.9.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn -q -B -Dmaven.test.skip=true clean package

FROM eclipse-temurin:17-jre
WORKDIR /app
RUN mkdir -p /app
COPY --from=build /app /build
RUN set -eux; \
    JAR_PATH="$(find /build -type f -name '*.jar' ! -name '*-sources.jar' ! -name '*-javadoc.jar' | head -n 1)"; \
    test -n "$JAR_PATH"; \
    cp "$JAR_PATH" /app/app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
