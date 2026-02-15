FROM oven/bun:debian

RUN apt update \
  && apt install -y --no-install-recommends default-jdk git ca-certificates bash \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/server
# COPY . .


RUN git clone https://github.com/LostCityRS/Engine-TS.git engine
WORKDIR /opt/server/engine
RUN bun install

WORKDIR /opt/server/
RUN git clone https://github.com/LostCityRS/Content.git content
#RUN chown -R bun:bun /opt/server

#USER bun


EXPOSE 8888/tcp
WORKDIR /opt/server/engine

ENTRYPOINT ["bun", "start"]
