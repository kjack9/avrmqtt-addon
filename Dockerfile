# Build a small static wrapper that maps lowercase Supervisor option env vars
# to the uppercase names the avrmqtt binary reads. The base image is a static
# Go binary on scratch with no shell, so a static Go wrapper is the most
# portable entrypoint.
FROM golang:1.23-alpine AS builder
WORKDIR /build
COPY go.mod wrapper.go .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o /wrapper .

# Final image: the AVR MQTT bridge with the static env-mapping wrapper.
FROM ghcr.io/kjack9/avrmqtt:v1.1.0

COPY --from=builder /wrapper /usr/local/bin/wrapper

# Preserve the base image's original command; the wrapper execs its args.
ENTRYPOINT ["/usr/local/bin/wrapper"]
CMD ["/usr/bin/avrmqtt"]
