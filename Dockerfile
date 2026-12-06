# syntax=docker/dockerfile:1

# ---- Stage 1: build the jar with Maven (big image, thrown away afterwards) ----
FROM eclipse-temurin:25-jdk AS build
WORKDIR /workspace
COPY . .
RUN ./mvnw -B -ntp -pl postern-server -DskipTests package

# ---- Stage 2: run it (small image, JRE only) ----
FROM eclipse-temurin:25-jre
LABEL org.opencontainers.image.source="https://github.com/RajeshMishra024/postern"

# Never run as root inside the container.
RUN useradd --system --uid 10001 postern
USER postern
WORKDIR /app

COPY --from=build /workspace/postern-server/target/postern-server-*.jar app.jar

# Sized for a 512 MB host: cap the heap at 70% of RAM, small thread stacks, one GC thread.
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=70 -XX:+UseSerialGC -Xss512k -Duser.timezone=UTC"

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]