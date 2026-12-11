FROM gradle:jdk21-alpine@sha256:0fc337f6b63a01c3f3dc26b7b4cf8d540578e28d07b157d1aee7e0cfb9c8ac1f AS builder

COPY . /project

RUN cd /project && ./gradlew build --no-daemon

FROM bellsoft/liberica-runtime-container:jre-slim@sha256:0d35c516591d9a4fff7e65a701b52ddc84726104df13736375635f92928ebb74 AS runner

RUN mkdir -p /app && mkdir -p /db

VOLUME /db

# Required at runtime (pass via `docker run -e`): BOT__ADMIN, BOT__TOKEN, DATABASE__LOCATION

COPY --from=builder /project/build/libs/topics-bot-0.2.0-all.jar /app/app.jar

CMD java -jar /app/app.jar

