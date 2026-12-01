FROM gradle:8-jdk17 AS build
COPY --chown=gradle:gradle . /home/gradle/project/
WORKDIR /home/gradle/project
RUN sed -i 's/\r$//' gradlew && sh gradlew --no-daemon bootJar

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
RUN addgroup -S app && adduser -S app -G app
COPY --from=build /home/gradle/project/build/libs/shoplite.jar /app/shoplite.jar
USER app
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/shoplite.jar"]