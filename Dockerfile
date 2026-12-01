# The base image is a static Go binary on scratch with no shell. Pull a
# static POSIX shell from busybox to run the entrypoint wrapper.
FROM busybox:stable AS shell

# Final image: the AVR MQTT bridge plus an entrypoint wrapper that maps
# lowercase Supervisor option env vars to the uppercase names the binary reads.
FROM ghcr.io/kjack9/avrmqtt:v1.1.0

COPY --from=shell /bin/sh /usr/local/bin/sh
COPY --chmod=755 entrypoint.sh /entrypoint.sh

# Preserve the base image's original command; the wrapper execs "$@".
ENTRYPOINT ["/usr/local/bin/sh", "/entrypoint.sh"]
CMD ["/usr/bin/avrmqtt"]
