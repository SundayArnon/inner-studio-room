# Inner Acting Studio - online room server (Unity dedicated server, Linux).
# The server download address is kept secret: set it in Render > Environment as SERVER_URL.
# Render passes environment variables to the Docker build as build args.
FROM ubuntu:22.04
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl && rm -rf /var/lib/apt/lists/*
RUN useradd -m -u 1000 user
WORKDIR /home/user/app
ARG SERVER_URL
RUN test -n "$SERVER_URL" && curl -fsSL "$SERVER_URL" | tar -xz \
 && chmod +x InnerStudioServer.x86_64 && chown -R user /home/user/app
USER user
ENV PORT=10000
EXPOSE 10000
CMD ./InnerStudioServer.x86_64 -batchmode -nographics -inner-server -port ${PORT:-10000} -logFile -
