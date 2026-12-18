# Inner Acting Studio - online room server (Unity dedicated server, Linux).
# The server files are fetched from the game's own website when the Space builds.
FROM ubuntu:22.04
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl && rm -rf /var/lib/apt/lists/*
RUN useradd -m -u 1000 user
WORKDIR /home/user/app
# Change VERSION to make the Space download a newer server.
ARG VERSION=1
RUN curl -fsSL "https://play.inneractingstudio.com/server/InnerStudioServer.tar.gz?v=${VERSION}" | tar -xz \
 && chmod +x InnerStudioServer.x86_64 && chown -R user /home/user/app
USER user
ENV PORT=10000
EXPOSE 10000
# Render (and most hosts) pass the port to listen on in $PORT.
CMD ./InnerStudioServer.x86_64 -batchmode -nographics -inner-server -port ${PORT:-10000} -logFile -