FROM gradle:jdk21-alpine@sha256:923dc6af89d16660e924c1f8de79596239c620e06945f05e3d97cb740b2dbef5 AS builder

COPY . /project

RUN cd /project && ./gradlew build --no-daemon

FROM bellsoft/liberica-runtime-container:jre-slim@sha256:4f8dd82ab19fe40159b46d0d3022bc7a4bab65b560d828b15b2fe16f366822ad AS runner

RUN mkdir -p /app && mkdir -p /db

VOLUME /db

# Required at runtime (pass via `docker run -e`): BOT__ADMIN, BOT__TOKEN, DATABASE__LOCATION

COPY --from=builder /project/build/libs/topics-bot-0.2.0-all.jar /app/app.jar

CMD java -jar /app/app.jar

