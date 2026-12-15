# Builds Tessera from a tagged release of its source repository.
# TESSERA_REPO and TESSERA_REF are set by the workflow in .github/workflows/build.yaml.
FROM rust:1-alpine AS build
RUN apk add --no-cache musl-dev gcc
ARG TESSERA_REPO=martial-plains/tessera
ARG TESSERA_REF=v0.4.0
ADD https://github.com/${TESSERA_REPO}/archive/refs/tags/${TESSERA_REF}.tar.gz /tessera.tar.gz
RUN mkdir /src && tar xzf /tessera.tar.gz --strip-components=1 -C /src
WORKDIR /src
RUN cargo build --release --locked

FROM alpine:3.21
# python3 is only there so add-ons written in Python (see the Tessera README) can run.
RUN apk add --no-cache chromaprint python3
COPY --from=build /src/target/release/tessera /usr/local/bin/tessera
COPY run.sh /run.sh
RUN chmod +x /run.sh
# Home Assistant keeps /data between restarts and includes it in backups.
ENV CRATE_DB=/data/crate.db CRATE_NO_BROWSER=1 CRATE_REQUIRE_PASSWORD=1
EXPOSE 8765
CMD ["/run.sh"]
