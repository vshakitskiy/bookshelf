ARG ERLANG_VERSION=28.1
ARG GLEAM_VERSION=v1.13.0

# Gleam
FROM ghcr.io/gleam-lang/gleam:${GLEAM_VERSION}-scratch AS gleam

# Build
FROM erlang:${ERLANG_VERSION}-alpine as build
COPY --from=gleam /bin/gleam /bin/gleam
COPY . /app/
RUN cd /app && gleam export erlang-shipment

# Final
FROM erlang:${ERLANG_VERSION}-alpine
COPY --from=build /app/build/erlang-shipment /app
WORKDIR /app
ENTRYPOINT ["/app/entrypoint.sh"]
CMD ["run"]